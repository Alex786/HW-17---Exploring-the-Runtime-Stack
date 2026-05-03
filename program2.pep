; Alexander Brown
; HW 17 - Program 2: Binary to Decimal
; CSCI 320

        BR      main
charIn: .EQUATE 0xFC15    ; Input device address
charOut:.EQUATE 0xFC16    ; Output device address
newline:.EQUATE '\n'      ; Newline sentinel
zero:   .EQUATE '0'       ; ASCII for 0
one:    .EQUATE '1'       ; ASCII for 1
temp:   .BLOCK  2         ; Temporary storage
stackEnd:.EQUATE 0xFB8F

; Main program
main:   LDBA    charIn,d  ; Read character from input
        STBA    0,s       ; Store character on stack
        SUBSP   1,i       ; Decrement SP by 1 (push)
        
        ; Check if character is newline
        LDBA    1,s       ; Load the character we just stored
        CPBA    newline,i
        BREQ    convert   ; If newline, start conversion
        
        ; Check if character is 0 or 1
        CPBA    zero,i
        BREQ    main      ; If 0, read next character
        CPBA    one,i
        BREQ    main      ; If 1, read next character
        
        ; Not 0 or 1, ignore and pop from stack
        ADDSP   1,i       ; Increment SP by 1 (pop)
        BR      main      ; Read next character

; Conversion routine
convert:LDWA    0,i       ; Initialize result to 0
        STWA    temp,d
        
convLp: MOVSPA            ; Get current SP value
        STWA    temp,d    ; Store in temp
        LDWA    stackEnd,i ; Compare with stack end 
        CPWA    temp,d
        BREQ    printRes  ; If equal, we're done
        
        ADDSP   1,i       ; Increment SP by 1 (pop)
        LDBA    0,s       ; Load character from stack
        
        ; Check if character is 0 or 1
        CPBA    zero,i
        BREQ    isZero
        CPBA    one,i
        BREQ    isOne
        BR      convLp    ; Ignore other characters

isZero: LDWA    temp,d    ; For 0, just shift left
        ASLA
        STWA    temp,d
        BR      convLp

isOne:  LDWA    temp,d    ; For 1, shift left and add 1
        ASLA
        ADDA    1,i
        STWA    temp,d
        BR      convLp

; Print the result
printRes:DECO    temp,d   ; Print decimal result
        STOP
        .END