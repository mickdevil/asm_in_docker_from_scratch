

.intel_syntax noprefix
.global	_start

.equ	SYS_WRITE,	1
.equ	SYS_EXIT,	60
.equ	STDOUT,		1


.text
    _start :
	mov	rax, SYS_WRITE
	mov     rdi, STDOUT
	lea     rsi, [hello + rip]
	mov     rdx, 10
	syscall
	mov	rax, SYS_EXIT
	mov	rdi, 0
	syscall	




.data
    hello :
	.ascii "hello asm\n" //9






