#!/usr/bin/env python3
"""Convert an Apple 1 / WozMon hex listing to Motorola S-Records (S19).

Accepted input lines:
    0200: 11 22 33    store bytes starting at $0200
    : 44 55           continue after the previous byte
    0200R  (or R)     run command, sets the S9 start address
Blank lines, text after ';' or '#', and a leading '\\' prompt are ignored.
"""

import argparse
import re
import sys

DATA_RE = re.compile(r"^([0-9A-F]{1,4})?\s*:(.*)$")
RUN_RE = re.compile(r"^([0-9A-F]{1,4})?\s*R$")
BYTE_RE = re.compile(r"^[0-9A-F]{1,2}$")


def parse_wozmon(lines):
    """Return (segments, start). Each segment is [address, bytearray]."""
    segments = []
    start = None
    next_addr = None   # where a ':' continuation line writes
    last_addr = None   # most recent address, used by a bare 'R'

    for number, raw in enumerate(lines, 1):
        line = re.split(r"[;#]", raw)[0].strip().lstrip("\\").strip().upper()
        if not line:
            continue

        run = RUN_RE.match(line)
        if run:
            start = int(run[1], 16) if run[1] else last_addr
            if start is None:
                raise ValueError(f"line {number}: 'R' with no address")
            last_addr = start
            continue

        match = DATA_RE.match(line)
        if not match:
            raise ValueError(f"line {number}: unrecognized line: {raw.strip()!r}")

        addr = int(match[1], 16) if match[1] else next_addr
        if addr is None:
            raise ValueError(f"line {number}: ':' line before any address")

        tokens = match[2].split()
        bad = [t for t in tokens if not BYTE_RE.match(t)]
        if bad:
            raise ValueError(f"line {number}: invalid byte {bad[0]!r}")
        data = bytes(int(t, 16) for t in tokens)

        if addr + len(data) > 0x10000:
            raise ValueError(f"line {number}: data runs past $FFFF")

        last_addr = addr
        next_addr = addr + len(data)
        if not data:
            continue

        # Merge with the previous segment if contiguous
        if segments and segments[-1][0] + len(segments[-1][1]) == addr:
            segments[-1][1].extend(data)
        else:
            segments.append([addr, bytearray(data)])

    return segments, start


def srecord(rtype, addr, data=b""):
    """Build one record with a 16-bit address."""
    # count covers 2 address bytes, the data, and 1 checksum byte
    body = bytes([len(data) + 3, addr >> 8, addr & 0xFF]) + bytes(data)
    checksum = ~sum(body) & 0xFF
    return f"S{rtype}{body.hex().upper()}{checksum:02X}"


def convert(segments, start, record_len=16, header="HDR"):
    records = [srecord(0, 0, header.encode("ascii"))]
    count = 0
    for base, data in segments:
        for offset in range(0, len(data), record_len):
            records.append(srecord(1, base + offset, data[offset:offset + record_len]))
            count += 1
    if count <= 0xFFFF:
        records.append(srecord(5, count))
    records.append(srecord(9, start))
    return records


def main():
    parser = argparse.ArgumentParser(
        description="Convert a WozMon hex file to Motorola S-Records.")
    parser.add_argument("input", help="input hex file ('-' for stdin)")
    parser.add_argument("output", nargs="?",
                        help="output S-record file (default: stdout)")
    parser.add_argument("-l", "--length", type=int, default=16,
                        help="data bytes per record, 1-252 (default: 16)")
    parser.add_argument("-s", "--start", type=lambda s: int(s.lstrip("$"), 16),
                        help="start address in hex (default: from 'R' command, "
                             "else first data address)")
    parser.add_argument("--header", default="HDR", help="S0 header text")
    args = parser.parse_args()

    if not 1 <= args.length <= 252:
        parser.error("length must be between 1 and 252")
    if args.start is not None and not 0 <= args.start <= 0xFFFF:
        parser.error("start address must be between 0 and FFFF")
    if not args.header.isascii() or len(args.header) > 252:
        parser.error("header must be ASCII, at most 252 characters")

    try:
        if args.input == "-":
            segments, start = parse_wozmon(sys.stdin)
        else:
            with open(args.input, encoding="ascii") as f:
                segments, start = parse_wozmon(f)

        if not segments:
            raise ValueError("no data found in input")

        if args.start is not None:
            start = args.start
        elif start is None:
            start = segments[0][0]

        text = "\n".join(convert(segments, start, args.length, args.header)) + "\n"

        if args.output:
            with open(args.output, "w", encoding="ascii") as f:
                f.write(text)
        else:
            sys.stdout.write(text)
    except (OSError, ValueError) as e:
        sys.exit(f"error: {e}")


if __name__ == "__main__":
    main()
