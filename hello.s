.global _main
.align 2

 _main:
    b _printf
    b _terminate

_printf:
    mov X0, #1
    adr X1, helloworld // the address of hello world string 
    mov X2, #12 // the length of the string in bytes
    mov X16, #4 // write to stdout
    svc 0

_terminate:
    mov X0, #0
    mov X16, #1
    svc 0

helloworld:
    .ascii "hello world\n"