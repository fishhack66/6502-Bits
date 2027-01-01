#!/usr/bin/env python3
"""Convert a Motorola S-Record file to Apple 1 monitor (Woz Monitor) format.

Output lines look like:   0280: A9 00 8D 10 D0 A9 01 60

Usage:
    srec2apple1.py input.srec [output.txt]
    srec2apple1.py < input.srec > output.txt
"""

import sys

BYTES_PER_LINE = 8
ADDR_LEN = {"1": 2, "2": 3, "3": 4}  # S1/S2/S3 address field sizes in bytes


def parse_srec(lines):
    """Return dict of address -> byte value from all data records."""
    memory = {}
    for lineno, raw in enumerate(lines, 1):
        line = raw.strip()
        if not line:
            continue
        if line[0] != "S" or len(line) < 4:
            sys.exit(f"Line {lineno}: not an S-Record")
        rtype = line[1]
        try:
            data = bytes.fromhex(line[2:])
        except ValueError:
            sys.exit(f"Line {lineno}: invalid hex digits")
        if len(data) < 1 or data[0] != len(data) - 1:
            sys.exit(f"Line {lineno}: byte count mismatch")
        if (sum(data) & 0xFF) != 0xFF:
            sys.exit(f"Line {lineno}: checksum error")
        if rtype not in ADDR_LEN:
            continue  # header, count, and start-address records carry no data
        n = ADDR_LEN[rtype]
        addr = int.from_bytes(data[1:1 + n], "big")
        payload = data[1 + n:-1]
        for i, b in enumerate(payload):
            memory[addr + i] = b
    return memory


def write_apple1(memory, out):
    """Write memory as Apple 1 monitor lines, starting a new line at gaps."""
    if not memory:
        return
    if max(memory) > 0xFFFF:
        sys.exit("Error: data above $FFFF cannot be represented in Apple 1 format")
    addrs = sorted(memory)
    start = prev = addrs[0]
    run = [memory[start]]
    runs = []
    for a in addrs[1:]:
        if a == prev + 1:
            run.append(memory[a])
        else:
            runs.append((start, run))
            start, run = a, [memory[a]]
        prev = a
    runs.append((start, run))

    for start, run in runs:
        for i in range(0, len(run), BYTES_PER_LINE):
            chunk = run[i:i + BYTES_PER_LINE]
            hexbytes = " ".join(f"{b:02X}" for b in chunk)
            out.write(f"{start + i:04X}: {hexbytes}\n")


def main():
    args = sys.argv[1:]
    if len(args) > 2 or (args and args[0] in ("-h", "--help")):
        print(__doc__)
        sys.exit(0 if args and args[0] in ("-h", "--help") else 1)

    infile = open(args[0], "r") if args else sys.stdin
    memory = parse_srec(infile)
    if args:
        infile.close()

    if len(args) == 2:
        with open(args[1], "w", newline="\n") as out:
            write_apple1(memory, out)
    else:
        write_apple1(memory, sys.stdout)


if __name__ == "__main__":
    main()
