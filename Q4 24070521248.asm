ORG 0000H

    MOV A, #05H     ; Load digit '5' (0000 0101)
    
    ; Logic: Move '5' to the upper nibble (tens place)
    SWAP A          ; A becomes 50H (0101 0000)
    
    ; Logic: Combine with digit '9'
    MOV R0, #09H    ; Load digit '9'
    ORL A, R0       ; 50H OR 09H = 59H
    
    MOV B, A        ; Store '59' in Register B


    MOV A, #00H     ; Load digit '0' (0000 0000)
    
    ; Logic: Move '0' to upper nibble
    SWAP A          ; A remains 00H (Logic consistency)
    
    ; Logic: Combine with digit '9'
    MOV R1, #09H    ; Load digit '9'
    ORL A, R1       ; 00H OR 09H = 09H

STOP:
    SJMP STOP
END