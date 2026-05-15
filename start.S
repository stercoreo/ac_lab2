.syntax unified
.cpu cortex-m4
.thumb
.global vtable
.global hard_reset
.section .isr_vector, "a", %progbits
.type vtable, %object
vtable:
    .word stack_start
    .word __hard_reset + 1
.size vtable, . - vtable
.section .text.hard_reset, "ax", %progbits
.type hard_reset, %function
hard_reset:
    bl lab2
1:  b 1b
.size hard_reset, . - hard_reset
.set __hard_reset, hard_reset
