; Name: karim ali abd elfatah mahmoud
; Student ID: 2025000670
; Section: section 1
; Question: Q3 - Count Even and Odd Numbers

LDA 2500H          ; read array size N
MOV C, A           ; counter C = N
MVI D, 00H         ; D = even counter
MVI E, 00H         ; E = odd counter
LXI H, 2501H       ; HL points to first element

CHECK: MOV A, M    ; load current element
ANI 01H            ; check LSB (0 = even, 1 = odd)
JNZ ODD            ; jump if odd

EVEN: INR D        ; increment even count
JMP NEXT

ODD: INR E         ; increment odd count

NEXT: INX H        ; point to next memory address
DCR C              ; decrement remaining count
JNZ CHECK          ; loop while C != 0

MOV A, D
STA 2600H          ; store even count at 2600H
MOV A, E
STA 2601H          ; store odd count at 2601H
HLT                ; halt execution