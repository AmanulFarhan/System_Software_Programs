data segment
msg1 db 0Ah,0Dh,'Enter a string: $'
msg2 db 0Ah,0Dh,'It is a palindrome.$'
msg3 db 0Ah,0Dh,'It is not a palindrome.$'

input db 20 ; max input size = 20 chars
      db 0 ; will hold number of chars entered
      db 20 dup(?) ; actual data storage

len db ? ; store actual string length
data ends

code segment
assume cs:code, ds:data

start:
    mov ax, data
    mov ds, ax

    ; -------- Display prompt --------
    lea dx, msg1
    mov ah, 09h
    int 21h

    ; -------- Read string from user --------
    lea dx, input
    mov ah, 0Ah
    int 21h

    ; Get string length
    mov cl, [input+1] ; number of characters typed
    mov len, cl
    mov si, offset input+2 ; start of string

    mov di, si
    add di, cx
    dec di ; point to last character

check_loop:
    mov al, [si]
    mov bl, [di]
    cmp al, bl
    jne not_palindrome
    inc si
    dec di
    cmp si, di
    jb check_loop

palindrome:
    lea dx, msg2
    mov ah, 09h
    int 21h
    jmp exit

not_palindrome:
    lea dx, msg3
    mov ah, 09h
    int 21h

exit:
    mov ah, 4Ch
    int 21h

code ends
end start
