              * = $0400
              BRK
              .BYTE $0B    ;%00001011
              .BYTE $04    ;%00000100
              ASL A
              BRK
              .BYTE $9E    ;%10011110
              AND ($30),Y
              .BYTE $33    ;%00110011 '3'
              .BYTE $37    ;%00110111 '7'
              BRK
              BRK
              BRK
              LDA #$5A
              STA $84
              STA $56
              LDA #$0C
              STA $85
              STA $57
              LDA #$FF
              LDY #$00
              STA ($56),Y
              CLD
              LDA #$DF
              STA $0A
              LDA #$00
              STA $5E
              LDA #$20
              STA $5F
L042C         LDX #$FF
              TXS
              LDX #$7F
              STX $0B
              LDX #$07
L0435         LDA $0B98,X
              JSR L0BA2
              DEX
              BPL L0435
L043E         JSR L05BE
              BCS L048D
              JSR L0BA0
              JSR L0697
              BEQ L042C
L044B         JSR L04D7
L044E         BMI L042C
L0450         LDA ($40),Y
              CMP #$20
              BNE L046E
              JSR L0696
              BNE L0474
              INY
              LDA ($40),Y
              BMI L042C
              TYA
              CLC
              ADC $40
              STA $40
              BCC L046A
              INC $41
L046A         LDY #$02
              BNE L0450
L046E         JSR L04EE
              JMP L044E
L0474         LDA $40
              STA $48
              LDA $41
              STA $49
              JSR L04DF
              BMI L042C
              LDA $48
              CMP $40
              LDA $49
              SBC $41
              BCC L0450
              BCS L044B
L048D         STY $4A
              STA $50
              STX $51
              CPX #$00
L0495         BMI L042C
              ORA $51
              BEQ L04A2
              LDA $03A0,Y
              CMP #$2F
              BNE L04FF
L04A2         JSR L04D7
L04A5         JSR L0BA0
              JSR L04AE
              JMP L04A5
L04AE         LDY #$00
              LDA ($40),Y
              BMI L0495
              TAX
              INY
              TYA
              PHA
              LDA ($40),Y
              JSR L0AD0
              PLA
              TAY
              INY
              JSR L0B79
              TYA
              CLC
              ADC $40
              STA $40
              BCC L04CD
              INC $41
L04CD         RTS
L04CE         LDY #$01
L04D0         INY
              LDA ($40),Y
              BNE L04D0
              INY
              RTS
L04D7         LDA $84
              LDY $85
L04DB         STA $40
              STY $41
L04DF         LDY #$01
              LDA ($40),Y
              CMP $50
              DEY
              LDA ($40),Y
              BMI L04FE
              SBC $51
              BCS L04FC
L04EE         JSR L04CE
              TYA
              CLC
              ADC $40
              LDY $41
              BCC L04DB
              INY
              BCS L04DB
L04FC         INY
              INY
L04FE         RTS
L04FF         LDY #$00
              LDA ($56),Y
              CMP #$FF
              BNE L0495
              JSR L04D7
              BMI L054E
              LDY #$00
              LDA ($40),Y
              CMP $51
              BNE L054E
              INY
              LDA ($40),Y
              CMP $50
              BNE L054E
              JSR L04CE
              LDA $40
              STA $44
              LDA $41
              STA $45
L0526         LDX #$00
              LDA ($44),Y
              STA ($44,X)
              TYA
              CLC
              ADC $44
              LDX $45
              BCC L0535
              INX
L0535         CMP $56
              BNE L053D
              CPX $57
              BEQ L0546
L053D         INC $44
              BNE L0526
              INC $45
              JMP L0526
L0546         LDA $44
              STA $56
              LDA $45
              STA $57
L054E         LDX $4A
              LDY #$03
              LDA $03A0,X
              BEQ L05AB
L0557         INY
              INX
              LDA $03A0,X
              BNE L0557
              CLC
              TYA
              ADC $56
              LDX $57
              BCC L0567
              INX
L0567         PHA
              CMP $5E
              TXA
              SBC $5F
              BCS L05AE
              LDA $56
              STA $44
              LDA $57
              STA $45
              PLA
              STA $56
              STX $57
              LDX #$00
L057E         LDA ($44,X)
              STA ($44),Y
              DEC $44
              LDA $44
              CMP #$FF
              BNE L058C
              DEC $45
L058C         CMP $40
              LDA $45
              SBC $41
              BCS L057E
              LDY #$00
              LDA $51
              STA ($40),Y
              INY
              LDA $50
              STA ($40),Y
              LDX $4A
              DEX
L05A2         INX
              INY
              LDA $03A0,X
              STA ($40),Y
              BNE L05A2
L05AB         JMP L043E
L05AE         JMP L042C
L05B1         LDA ($40),Y
              CMP #$3A
              BCS L05BA
              CMP #$30
              RTS
L05BA         CLC
              RTS
L05BC         SEC
L05BD         RTS
L05BE         JSR L0BA5
L05C1         JSR L05B1
              BCC L05BD
              LDA #$00
              STA $48
L05CA         CLC
              STA $49
              LDA ($40),Y
              AND #$0F
              ADC $49
              LDX $48
              BCC L05D8
              INX
L05D8         STA $49
              STX $4A
              STX $48
              INY
              PHA
              JSR L05B1
              PLA
              BCC L05BC
              ASL A
              ROL $48
              ASL A
              ROL $48
              CLC
              ADC $49
              PHA
              LDA $48
              ADC $4A
              STA $48
              PLA
              ASL A
              ROL $48
              JMP L05CA
L05FD         LDY #$00
L05FF         PHA
              LDA $0B8E,Y
              STA $4C
              LDA $0B93,Y
              STA $4D
              PLA
              JSR L09B4
              PHA
              LDA $49
              ORA #$30
              STA $03F1,Y
              PLA
              INY
              CPY #$05
              BNE L05FF
              LDX #$00
L061E         INX
              CPX #$05
              BEQ L062A
              LDA $03F0,X
              CMP #$30
              BEQ L061E
L062A         RTS
L062B         CMP #$20
              BEQ L0696
              LDX #$00
              STX $50
              STX $51
              PHA
              INY
              LDA ($40),Y
              DEY
              BIT $0A
              BNE L066C
              PLA
              CMP #$5D
              BNE L065C
              LDY $0B
              INY
              LDA $0100,Y
              STA $46
              INY
              LDA $0100,Y
              STA $40
              INY
              LDA $0100,Y
              STA $41
              STY $0B
              JMP L0693
L065C         CMP #$40
              BNE L066D
              INY
              STY $46
              LDA #$00
              TAX
              JSR L069C
              JMP L0693
L066C         PLA
L066D         CMP #$22
              BNE L0678
              INY
              JSR L0B7B
              JMP L0697
L0678         CMP #$2F
              BNE L0682
              JSR L0BA0
              JMP L0696
L0682         STY $47
              JSR L06C3
              JSR L09E4
              NOP
              NOP
              NOP
              LDA $50
              ORA $51
              BNE L069B
L0693         LDY $46
              BIT $C8
L0697         LDA ($40),Y
              BNE L062B
L069B         RTS
L069C         PHA
              JSR L0A58
              TXA
              STA $0100,Y
              DEY
              PLA
              STA $0100,Y
              DEY
              STY $0B
              RTS
L06AD         TXA
              PHA
              INY
              JSR L06CE
              STY $4B
              JSR L069C
              PLA
              TAX
              PLA
              LDY $4B
              RTS
L06BE         LDA #$3D
              JMP L098E
L06C3         LDA ($40),Y
              INY
              BIT $0A
              BEQ L06BE
              CMP #$3D
              BNE L06C3
L06CE         JSR L06ED
L06D1         PHA
              LDA ($40),Y
              BIT $0A
              BEQ L06E7
              CMP #$29
              BEQ L06EA
              CMP #$2C
              BEQ L06AD
              PLA
              JSR L0843
              JMP L06D1
L06E7         STY $46
              BIT $C8
              PLA
              RTS
L06ED         JSR L05C1
              BCS L0709
              CMP #$2D
              BNE L06FD
              INY
              JSR L06ED
L06FA         JMP L095B
L06FD         CMP #$2B
              BNE L070A
              INY
              JSR L06ED
              CPX #$00
              BMI L06FA
L0709         RTS
L070A         CMP #$23
              BNE L0717
              INY
              JSR L06ED
              CMP #$00
              JMP L086A
L0717         CMP #$25
              BNE L0724
              INY
              JSR L06ED
              LDA $42
              LDX $43
              RTS
L0724         CMP #$27
              BNE L075B
              INY
              JSR L06ED
              PHA
              TXA
              PHA
              LDA $58
              STA $4C
              LDA $59
              STA $4D
              LDA #$09
              LDX #$3D
              JSR L08F9
              JSR L0754
              STA $58
              STX $59
              PLA
              STA $4D
              PLA
              STA $4C
              TXA
              LDX #$00
              JSR L08F9
              TXA
              LDX #$00
L0754         CLC
              ADC #$01
              BCC L075A
              INX
L075A         RTS
L075B         CMP #$22
              BNE L0767
              LDX #$00
              INY
              LDA ($40),Y
              INY
              INY
              RTS
L0767         CMP #$24
              BNE L0794
              LDX #$00
              STX $49
              JSR L0829
              BCS L0777
              JMP L0BAB
L0777         PHA
              JSR L0829
              STA $48
              PLA
              BCC L0791
              ASL A
              ROL $49
              ASL A
              ROL $49
              ASL A
              ROL $49
              ASL A
              ROL $49
              ORA $48
              JMP L0777
L0791         LDX $49
              RTS
L0794         CMP #$3F
              BNE L07B4
              LDA $40
              PHA
              LDA $41
              PHA
              TYA
              PHA
              JSR L0BA8
              JSR L06CE
              STA $4B
              PLA
              TAY
              INY
              PLA
              STA $41
              PLA
              STA $40
              LDA $4B
              RTS
L07B4         CMP #$28
              BNE L07BC
              INY
              JMP L06CE
L07BC         JSR L080E
              CPX #$3A
              BEQ L07D1
              JSR L07EA
              LDY #$01
              LDA ($44),Y
              TAX
              DEY
              LDA ($44),Y
              JMP L07D8
L07D1         JSR L07DB
              LDX #$00
              LDA ($44,X)
L07D8         LDY $4B
              RTS
L07DB         JSR L07FA
L07DE         CLC
              ADC $4E
              PHA
              TXA
              ADC $4F
              TAX
              PLA
              JMP L0822
L07EA         CPX #$28
              BNE L081B
              JSR L07FA
              ASL A
              PHA
              TXA
              ROL A
              TAX
              PLA
              JMP L07DE
L07FA         JSR L081B
              LDY #$00
              LDA ($44),Y
              STA $4E
              INY
              LDA ($44),Y
              STA $4F
              LDY $4B
              INY
              JMP L06CE
L080E         LDA ($40),Y
              PHA
L0811         INY
              LDA ($40),Y
              CMP #$41
              BPL L0811
              TAX
              PLA
              RTS
L081B         LDX #$00
              AND #$3F
              ASL A
              ADC #$0A
L0822         STY $4B
              STA $44
              STX $45
              RTS
L0829         INY
              LDA ($40),Y
              SEC
              SBC #$30
              BCC L0842
              CMP #$0A
              BCC L083F
              SBC #$07
              CMP #$0A
              BCC L0841
              CMP #$10
              BCS L0841
L083F         SEC
              RTS
L0841         CLC
L0842         RTS
L0843         PHA
              TXA
              PHA
              LDA ($40),Y
              PHA
              INY
              LDA ($40),Y
              PHA
              CMP #$3D
              BEQ L0855
              CMP #$3E
              BNE L0856
L0855         INY
L0856         JSR L06ED
              STA $4C
              STX $4D
              PLA
              TAX
              PLA
              CMP #$3D
              BNE L0875
              PLA
              TAX
              PLA
L0867         JSR L08E8
L086A         BNE L08A3
              CPX #$00
              BNE L08A3
L0870         LDX #$00
              LDA #$01
              RTS
L0875         CMP #$3C
              BNE L08A7
              CPX #$3D
              BEQ L088A
              CPX #$3E
              BNE L0893
              PLA
              TAX
              PLA
              JSR L0867
              JMP L08CD
L088A         PLA
              TAX
              PLA
              JSR L08BB
              JMP L08CD
L0893         PLA
              TAX
              PLA
L0896         JSR L08E8
              CPX #$00
              BMI L08A1
              BVS L0870
              BVC L08A3
L08A1         BVC L0870
L08A3         LDA #$00
              TAX
              RTS
L08A7         CMP #$3E
              BNE L08D0
              CPX #$3D
              BNE L08B8
              PLA
              TAX
              PLA
              JSR L0896
              JMP L08CD
L08B8         PLA
              TAX
              PLA
L08BB         JSR L08E8
              CPX #$00
              BMI L08C6
              BVS L08A3
              BVC L08C8
L08C6         BVC L08A3
L08C8         CMP #$00
              JSR L086A
L08CD         EOR #$01
              RTS
L08D0         CMP #$2B
              BNE L08E1
              PLA
              TAX
              PLA
L08D7         CLC
              ADC $4C
              PHA
              TXA
              ADC $4D
              TAX
              PLA
              RTS
L08E1         CMP #$2D
              BNE L08F2
              PLA
              TAX
              PLA
L08E8         SEC
              SBC $4C
              PHA
              TXA
              SBC $4D
              TAX
              PLA
              RTS
L08F2         CMP #$2A
              BNE L0916
              PLA
              TAX
              PLA
L08F9         STA $49
              STX $4A
              LDA #$10
              STA $48
              LDA #$00
              TAX
L0904         LSR $4A
              ROR $49
              BCC L090D
              JSR L08D7
L090D         ASL $4C
              ROL $4D
              DEC $48
              BNE L0904
              RTS
L0916         CMP #$2F
              BNE L096A
              LDA #$00
              STA $4B
              LDA $4D
              BNE L0928
              LDA $4C
              BNE L093E
              BEQ L098E
L0928         BPL L093E
              INC $4B
              LDA $4C
              EOR #$FF
              STA $4C
              INC $4C
              BNE L0938
              DEC $4D
L0938         LDA $4D
              EOR #$FF
              STA $4D
L093E         PLA
              TAX
              PLA
              CPX #$00
              BPL L094A
              DEC $4B
              JSR L095B
L094A         JSR L09B4
              STA $42
              STX $43
              LDA $49
              LDX $4A
              DEC $4B
              INC $4B
              BEQ L0969
L095B         EOR #$FF
              CLC
              ADC #$01
              BNE L0963
              DEX
L0963         PHA
              TXA
              EOR #$FF
              TAX
              PLA
L0969         RTS
L096A         CMP #$26
              BNE L0976
              PLA
              AND $4D
              TAX
              PLA
              AND $4C
              RTS
L0976         CMP #$2E
              BNE L0982
              PLA
              ORA $4D
              TAX
              PLA
              ORA $4C
              RTS
L0982         CMP #$21
              BNE L098E
              PLA
              EOR $4D
              TAX
              PLA
              EOR $4C
              RTS
L098E         PHA
              JSR L0BA0
              LDA #$3F
              JSR L0BA2
              PLA
              JSR L0BA2
              LDA #$20
              JSR L0BA2
              LDY #$00
              LDA $41
              CMP #$03
              BNE L09AE
              JSR L0B79
              JMP L042C
L09AE         JSR L04AE
              JMP L042C
L09B4         PHA
              LDA #$00
              STA $48
L09B9         INC $48
              ASL $4C
              ROL $4D
              BCC L09B9
              ROR $4D
              ROR $4C
              STA $49
              STA $4A
              PLA
L09CA         JSR L08E8
              BCS L09D4
              JSR L08D7
              CLC
              BIT $38
              ROL $49
              ROL $4A
              DEC $48
              BEQ L0A0A
              LSR $4D
              ROR $4C
              JMP L09CA
L09E4         PHA
              LDY $47
              LDA ($40),Y
              CMP #$3B
              BNE L09FA
              PLA
              BNE L09F3
              TXA
              BEQ L09F4
L09F3         RTS
L09F4         LDX #$FF
              TXS
              JMP L046E
L09FA         CMP #$2E
              BNE L0A0B
              PLA
L09FF         TAY
              BEQ L0A0A
              LDA #$20
L0A04         JSR L0BA2
              DEY
              BNE L0A04
L0A0A         RTS
L0A0B         CMP #$40
              BNE L0A4B
              TXA
              PHA
              INY
              INY
              LDA ($40),Y
              JSR L081B
              PLA
              TAX
              PLA
              LDY $44
              STA $0000,Y
              STX $01,Y
              STA $4C
              STX $4D
              LDY $0B
              LDA $0101,Y
              LDX $0102,Y
              JSR L0896
              BNE L0A43
              LDA $0103,Y
              STA $46
              LDA $0104,Y
              STA $40
              LDA $0105,Y
              STA $41
              RTS
L0A43         LDA $0B
              CLC
              ADC #$05
              STA $0B
              RTS
L0A4B         CMP #$21
              BNE L0A6F
              PLA
              STA $50
              STX $51
              ORA $51
              BEQ L0A6E
L0A58         LDY $0B
              LDA $41
              STA $0100,Y
              DEY
              LDA $40
              STA $0100,Y
              DEY
              LDA $46
              STA $0100,Y
              DEY
              STY $0B
L0A6E         RTS
L0A6F         CMP #$26
              BNE L0A8D
              INY
              LDA ($40),Y
              CMP #$3D
              BNE L0A8D
              PLA
              BNE L0A6E
              TXA
              BNE L0A6E
              LDA $84
              STA $56
              LDA $85
              STA $57
              LDA #$FF
              STA ($56,X)
              RTS
L0A8D         CMP #$24
              BNE L0A95
              PLA
              JMP L0BA2
L0A95         CMP #$3F
              BNE L0ADA
              INY
              LDA ($40),Y
              CMP #$28
              BNE L0AD7
              TXA
              PHA
              JSR L06ED
L0AA5         STA $52
              PLA
              TAX
              PLA
              JSR L0ABC
              TXA
              CLC
              ADC $52
              SEC
              SBC #$06
              BMI L0AB9
              JSR L09FF
L0AB9         JMP L0B6D
L0ABC         CPX #$00
              BMI L0AC3
              JMP L05FD
L0AC3         JSR L095B
              JSR L05FD
              LDA #$2D
              DEX
              STA $03F0,X
              RTS
L0AD0         PHA
              TXA
              PHA
              LDA #$05
              BNE L0AA5
L0AD7         JMP L0B3F
L0ADA         CMP #$3D
              BNE L0B05
              PLA
              STA $84
              STX $85
              STA $56
              STX $57
L0AE7         LDY #$00
              LDA ($56),Y
              BMI L0B02
              INY
L0AEE         INY
              BMI L0B02
              LDA ($56),Y
              BNE L0AEE
              TYA
              SEC
              ADC $56
              STA $56
              BCC L0AE7
              INC $57
              JMP L0AE7
L0B02         JMP L042C
L0B05         CMP #$3E
              BNE L0B1D
              PLA
              STA $4E
              STX $4F
              ORA $4F
              BEQ L0B31
              JSR L0B19
              CLD
              JMP L0B1C
L0B19         JMP ($004E)
L0B1C         PHA
L0B1D         TXA
              PHA
              LDY $47
              JSR L080E
              CPX #$3A
              BNE L0B32
              JSR L07DB
              PLA
              PLA
              LDY #$00
              STA ($44),Y
L0B31         RTS
L0B32         JSR L07EA
              LDY #$01
              PLA
              STA ($44),Y
              DEY
              PLA
              STA ($44),Y
              RTS
L0B3F         CMP #$3F
              BEQ L0B4E
              CMP #$24
              BEQ L0B52
              PLA
              JSR L0ABC
              JMP L0B6D
L0B4E         TXA
              JSR L0B53
L0B52         PLA
L0B53         PHA
              JSR L0B5D
              PLA
              AND #$0F
              JMP L0B61
L0B5D         LSR A
              LSR A
              LSR A
              LSR A
L0B61         CMP #$0A
              BMI L0B68
              CLC
              ADC #$07
L0B68         ADC #$30
              JMP L0BA2
L0B6D         LDA $03F0,X
              JSR L0BA2
              INX
              CPX #$06
              BNE L0B6D
L0B78         RTS
L0B79         LDA #$00
L0B7B         STA $4B
L0B7D         LDA ($40),Y
              CMP $4B
              BEQ L0B8C
              JSR L0BA2
              INY
              BNE L0B7D
              JMP L042C
L0B8C         INY
              RTS
              BPL L0B78
              .BYTE $64    ;%01100100 'd'
              ASL A
              ORA ($27,X)
              .BYTE $03    ;%00000011
              BRK
              BRK
              BRK
              ROL $4459
              EOR ($45,X)
              .BYTE $52    ;%01010010 'R'
              ROL A
              ORA $0DA9
L0BA2         JMP $FFD2
L0BA5         JSR L0BA0
L0BA8         JMP L0BAE
L0BAB         JMP L0BDF
L0BAE         JSR $FFCF
              CMP #$20
              BEQ L0BAE
              LDX #$00
L0BB7         STA $03A0,X
              SEC
              SBC #$0D
              BEQ L0BC5
              JSR $FFCF
              INX
              BNE L0BB7
L0BC5         STA $03A0,X
              LDA #$A0
              STA $40
              LDA #$03
              STA $41
              LDY #$00
              SEI
              LDA #$E9
              STA $0219
              LDA #$0B
              STA $021A
              CLI
              RTS
L0BDF         STY $4B
              JSR $FFE4
              LDY $4B
              LDX #$00
              RTS
              LDA $E812
              CMP #$EE
              BEQ L0BF3
              JMP $E685
L0BF3         JSR L0BF9
              JMP L042C
L0BF9         SEI
              LDA #$85
              STA $0219
              LDA #$E6
              STA $021A
              CLI
              RTS
              CLC
              BIT $38
              JSR L0BF9
              LDX #$00
              STX $CA
              STX $EE
              STX $020B
              INX
              STX $F1
              BCS L0C3C
              JSR $F667
              JSR $F83B
              JSR $F3FF
              JSR $F5AE
              BEQ L0C55
              JSR $F64D
              JSR $F422
              JSR $F88A
              JSR $F913
              LDA $020C
              AND #$10
              BNE L0C55
              RTS
L0C3C         LDA $84
              STA $F7
              LDA $85
              STA $F8
              LDX $56
              LDY $57
              INX
              BNE L0C4C
              INY
L0C4C         STX $E5
              STY $E6
              LDX #$00
              JMP $F6B1
L0C55         LDA #$3F
              JMP L0BA2
              .END

;auto-generated symbols and labels
 L0BA2        $0BA2
 L0435        $0435
 L05BE        $05BE
 L048D        $048D
 L0BA0        $0BA0
 L0697        $0697
 L042C        $042C
 L04D7        $04D7
 L046E        $046E
 L0696        $0696
 L0474        $0474
 L046A        $046A
 L0450        $0450
 L04EE        $04EE
 L044E        $044E
 L04DF        $04DF
 L044B        $044B
 L04A2        $04A2
 L04FF        $04FF
 L04AE        $04AE
 L04A5        $04A5
 L0495        $0495
 L0AD0        $0AD0
 L0B79        $0B79
 L04CD        $04CD
 L04D0        $04D0
 L04FE        $04FE
 L04FC        $04FC
 L04CE        $04CE
 L04DB        $04DB
 L054E        $054E
 L0535        $0535
 L053D        $053D
 L0546        $0546
 L0526        $0526
 L05AB        $05AB
 L0557        $0557
 L0567        $0567
 L05AE        $05AE
 L058C        $058C
 L057E        $057E
 L05A2        $05A2
 L043E        $043E
 L05BA        $05BA
 L0BA5        $0BA5
 L05B1        $05B1
 L05BD        $05BD
 L05D8        $05D8
 L05BC        $05BC
 L05CA        $05CA
 L09B4        $09B4
 L05FF        $05FF
 L062A        $062A
 L061E        $061E
 L066C        $066C
 L065C        $065C
 L0693        $0693
 L066D        $066D
 L069C        $069C
 L0678        $0678
 L0B7B        $0B7B
 L0682        $0682
 L06C3        $06C3
 L09E4        $09E4
 L069B        $069B
 L062B        $062B
 L0A58        $0A58
 L06CE        $06CE
 L098E        $098E
 L06BE        $06BE
 L06ED        $06ED
 L06E7        $06E7
 L06EA        $06EA
 L06AD        $06AD
 L0843        $0843
 L06D1        $06D1
 L05C1        $05C1
 L0709        $0709
 L06FD        $06FD
 L095B        $095B
 L070A        $070A
 L06FA        $06FA
 L0717        $0717
 L086A        $086A
 L0724        $0724
 L075B        $075B
 L08F9        $08F9
 L0754        $0754
 L075A        $075A
 L0767        $0767
 L0794        $0794
 L0829        $0829
 L0777        $0777
 L0BAB        $0BAB
 L0791        $0791
 L07B4        $07B4
 L0BA8        $0BA8
 L07BC        $07BC
 L080E        $080E
 L07D1        $07D1
 L07EA        $07EA
 L07D8        $07D8
 L07DB        $07DB
 L07FA        $07FA
 L0822        $0822
 L081B        $081B
 L07DE        $07DE
 L0811        $0811
 L0842        $0842
 L083F        $083F
 L0841        $0841
 L0855        $0855
 L0856        $0856
 L0875        $0875
 L08E8        $08E8
 L08A3        $08A3
 L08A7        $08A7
 L088A        $088A
 L0893        $0893
 L0867        $0867
 L08CD        $08CD
 L08BB        $08BB
 L08A1        $08A1
 L0870        $0870
 L08D0        $08D0
 L08B8        $08B8
 L0896        $0896
 L08C6        $08C6
 L08C8        $08C8
 L08E1        $08E1
 L08F2        $08F2
 L0916        $0916
 L090D        $090D
 L08D7        $08D7
 L0904        $0904
 L096A        $096A
 L0928        $0928
 L093E        $093E
 L0938        $0938
 L094A        $094A
 L0969        $0969
 L0963        $0963
 L0976        $0976
 L0982        $0982
 L09AE        $09AE
 L09B9        $09B9
 L09D4        $09D4
 L0A0A        $0A0A
 L09CA        $09CA
 L09FA        $09FA
 L09F3        $09F3
 L09F4        $09F4
 L0A0B        $0A0B
 L0A04        $0A04
 L0A4B        $0A4B
 L0A43        $0A43
 L0A6F        $0A6F
 L0A6E        $0A6E
 L0A8D        $0A8D
 L0A95        $0A95
 L0ADA        $0ADA
 L0AD7        $0AD7
 L0ABC        $0ABC
 L0AB9        $0AB9
 L09FF        $09FF
 L0B6D        $0B6D
 L0AC3        $0AC3
 L05FD        $05FD
 L0AA5        $0AA5
 L0B3F        $0B3F
 L0B05        $0B05
 L0B02        $0B02
 L0AEE        $0AEE
 L0AE7        $0AE7
 L0B1D        $0B1D
 L0B31        $0B31
 L0B19        $0B19
 L0B1C        $0B1C
 L0B32        $0B32
 L0B4E        $0B4E
 L0B52        $0B52
 L0B53        $0B53
 L0B5D        $0B5D
 L0B61        $0B61
 L0B68        $0B68
 L0B8C        $0B8C
 L0B7D        $0B7D
 L0B78        $0B78
 L0BAE        $0BAE
 L0BDF        $0BDF
 L0BC5        $0BC5
 L0BB7        $0BB7
 L0BF3        $0BF3
 L0BF9        $0BF9
 L0C3C        $0C3C
 L0C55        $0C55
 L0C4C        $0C4C
