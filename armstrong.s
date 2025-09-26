.section .text
.global main

main:
    addi sp, sp, -32
    sw   ra, 28(sp)
    sw   s0, 24(sp)
    sw   s1, 20(sp)
    sw   s2, 16(sp)
    addi s0, sp, 32

    li   s1, 100

outer_loop_start:
    li   t0, 1000
    bge  s1, t0, outer_loop_end

    li   s2, 0
    mv   t0, s1

    inner_loop_start:
        blez t0, inner_loop_end

        li   t1, 10
        rem  t2, t0, t1

        mul  t3, t2, t2
        mul  t3, t3, t2
        add  s2, s2, t3

        div  t0, t0, t1

        j    inner_loop_start

    inner_loop_end:
        bne  s2, s1, if_end

        mv   a0, s1
        call putint

        li   a0, 10
        call putch

    if_end:
        addi s1, s1, 1

    j    outer_loop_start

outer_loop_end:
    li   a0, 0
    lw   s2, 16(sp)
    lw   s1, 20(sp)
    lw   s0, 24(sp)
    lw   ra, 28(sp)
    addi sp, sp, 32
    ret
