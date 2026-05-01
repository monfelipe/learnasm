.global _start
.intel_syntax noprefix # no prefixes

_start:
    CALL print
    JMP exit
    
# yeah

print:
    MOV rax, 1
    MOV rdi, 1
    LEA rsi, [hello_str]
    MOV rdx, 15
    SYSCALL
    
    # i want separate

    MOV rax, 1
    MOV rdi, 1
    LEA rsi, [non_hello]
    MOV rdx, 11
    SYSCALL
    RET

exit:
    MOV rax, 60
    MOV rdi, 0
    SYSCALL

.section .data
    hello_str: .asciz "hello, world!\n"
    non_hello: .asciz "non-hello.\n"
