.section .text
.global _start
.global main
.global semihosting_write0

_start:
    cpsid i
    ldr sp, =stack_top
    bl main
halt_loop:
    b halt_loop

semihosting_write0:
    mov r1, r0         @ r1 = pointer to NUL-terminated string
    mov r0, #4         @ SYS_WRITE0 semihosting call
    svc #0x00123456
    bx lr

.section .bss
    .align 8
    .space 0x1000
stack_top:
