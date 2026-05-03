; Alexander Brown
; HW 17 - Program 1: Reverse a String
; CSCI 320

        BR      main
charIn: .EQUATE 0xFC15    ; Input device address
charOut:.EQUATE 0xFC16    ; Output device address
sentinel:.EQUATE '$'      ; Sentinel character
stackEnd:.EQUATE 0xFB8F   ; End of stack space
temp:   .BLOCK  2

main:    LDBA    charIn,d  ; Read character from input
         STBA    0,s       ; Store character on stack (offset 0)
         SUBSP   1,i       ; Decrement SP by 1 (push)
        
         ; Check if character is sentinel
         LDBA    1,s       ; Load the character we just stored
         CPBA    sentinel,i
         BRNE    main      ; If not sentinel, read next character
         ADDSP   1,i
        
        ; Now print characters in reverse
print:   MOVSPA  ;move sp value to a
         STWA    temp,d
         LDWA    stackEnd,i
         CPWA    temp,d
         BRLT    st

         ADDSP   1,i       ; Increment SP by 1 (pop)
         LDBA    0,s       ; Load character from stack
         STBA    charOut,d ; Print character
        
         ; Check if stack is empty (SP back to initial position)
         CPBA    sentinel,i
         BRNE    print     ; If not sentinel, keep printing

st:      STOP
         .END