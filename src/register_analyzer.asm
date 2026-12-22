section .data
    value_a dq 100
    value_b dq 250
    value_c dq 500
    byte_data db 0x3A
    word_data dw 0x1234
    numbers dq 10, 20, 30, 40, 50
    bit_a db 0x3C
    bit_b db 0x0F

section .bss
    direct_result resq 1
    indirect_result resq 1
    indexed_result resq 1
    second_result resq 1
    third_result resq 1
    fifth_result resq 1
    and_result resb 1
    or_result resb 1
    xor_result resb 1
    not_result resb 1

section .text
    global main

main:
    push rbp
    mov rbp, rsp
    push rbx

    ; register assign
    mov rax, [value_a]
    mov rbx, [value_b]
    mov rcx, [value_c]
    mov al, [byte_data]
    mov dx, [word_data]

    ; register rel
    mov rax, 0x123456789ABCDEF0
    mov al, 0x55
    mov ax, 0x1122
    mov eax, 0xAABBCCDD

    ; register and immediate addressing
    mov rax, rbx
    mov rcx, 100
    mov rdx, 0x1234

    ; direct addrs
    mov rax, [numbers]
    mov [direct_result], rax

    ; indirect addrs
    lea rbx, [numbers]
    mov rax, [rbx]
    mov [indirect_result], rax

    ; indexed addrs
    mov rcx, 2
    mov rax, [rbx + rcx*8]
    mov [indexed_result], rax

    ; array elmnts
    mov rax, [rbx + 8]
    mov [second_result], rax

    mov rax, [rbx + 16]
    mov [third_result], rax

    mov rcx, 4
    mov rax, [rbx + rcx*8]
    mov [fifth_result], rax

    ; zero flag
    mov rax, 25
    sub rax, 25

    ; carry & sign
    mov ax, 3
    sub ax, 5

    ; overflow
    mov al, 127
    add al, 1

    ; and
    mov al, [bit_a]
    and al, [bit_b]
    mov [and_result], al

    ; or
    mov al, [bit_a]
    or al, [bit_b]
    mov [or_result], al

    ; xor
    mov al, [bit_a]
    xor al, [bit_b]
    mov [xor_result], al

    ; not
    mov al, [bit_a]
    not al
    mov [not_result], al

    ; the end
    xor eax, eax
    pop rbx
    pop rbp
    ret
