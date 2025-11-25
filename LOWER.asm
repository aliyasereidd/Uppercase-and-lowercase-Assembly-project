.model small
.stack 100h
.data
    msg1 db "Enter a word: $"
    upperMsg db 13,10, "Uppercase letters: $"
    lowerMsg db 13,10, "Lowercase letters: $"
    inputStr db 50 dup('$')   

.code
main proc
    mov ax, @data
    mov ds, ax
    mov dx, offset msg1
    mov ah, 9
    int 21h
    mov si, offset inputStr
read_loop:
    mov ah, 1
    int 21h
    cmp al, 13       
    je done_input
    mov [si], al
    inc si
    jmp read_loop

done_input:
    mov [si], '$'    
                        
    mov si, offset inputStr
    mov bl, 0        
    mov bh, 0      

count_loop:
    mov al, [si]
    cmp al, '$'
    je show_result
    cmp al, 'A'
    jb check_small
    cmp al, 'Z'
    ja check_small
    inc bl
    jmp next_char

check_small:
    cmp al, 'a'
    jb next_char
    cmp al, 'z'
    ja next_char
    inc bh

next_char:
    inc si
    jmp count_loop

show_result:
    mov dx, offset upperMsg
    mov ah, 9
    int 21h

    mov al, bl
    call PrintNumber
    mov dx, offset lowerMsg
    mov ah, 9
    int 21h

    mov al, bh
    call PrintNumber

    mov ah, 4Ch
    int 21h
main endp
PrintNumber proc
    add al, 30h
    mov dl, al
    mov ah, 2
    int 21h
    ret
PrintNumber endp
end main
