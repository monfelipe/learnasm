.global _start
.intel_syntax noprefix

_start:
    CALL print
    JMP exit
    

print:
    MOV rax, 1
    MOV rdi, 1
    LEA rsi, [hello_str]
    MOV rdx, 15
    SYSCALL

    MOV rax, 1
    MOV rdi, 1
    LEA rsi, [non_hello]
    MOV rdx, 11
    SYSCALL
    RET

exit:
    MOV rax, 0x3c
    MOV rdi, 0
    SYSCALL

.section .data
    hello_str: .asciz "hello, world!\n"
    non_hello: .asciz "non-hello.\n"
