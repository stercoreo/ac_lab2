// Variant 0: (a + b) / 2 + c!
//
// Order of operations:
//   1. Add a and b: a + b
//   2. Divide by 2 (arithmetic shift right by 1): (a + b) / 2
//   3. Compute factorial of c: c!
//   4. Add results: (a + b) / 2 + c!
//
// Test cases:
//   a=4, b=6, c=3  -> (4+6)/2 + 3! = 5 + 6  = 11
//   a=2, b=8, c=4  -> (2+8)/2 + 4! = 5 + 24 = 29

.syntax unified
.cpu cortex-m4
.thumb

.global lab2
.type lab2, %function

lab2:
    push {lr}

    // Case 1: a=4, b=6, c=3 -> expected 11
    movs r0, #4
    movs r1, #6
    movs r2, #3
    bl compute_expr
    mov r4, r0              // r4 = 11

    // Case 2: a=2, b=8, c=4 -> expected 29
    movs r0, #2
    movs r1, #8
    movs r2, #4
    bl compute_expr
    mov r5, r0              // r5 = 29

lab2_done:
    pop {pc}

// compute_expr - calculates (a+b)/2 + c!
// Input:  r0 = a, r1 = b, r2 = c
// Output: r0 = result
// Clobbers: r3, r4
.global compute_expr
.type compute_expr, %function

compute_expr:
    push {r4, lr}

    // Step 1: a + b
    adds r3, r0, r1         // r3 = a + b

    // Step 2: (a + b) / 2  (arithmetic shift right preserves sign)
    asrs r3, r3, #1         // r3 = (a + b) / 2

    // Step 3: c! - iterative factorial
    // r2 = c (argument), result accumulates in r0
    movs r0, #1             // result = 1
    movs r4, r2             // r4 = n = c

fact_loop:
    cmp r4, #1
    ble fact_done           // if n <= 1, exit loop
    muls r0, r4, r0         // result *= n
    subs r4, r4, #1         // n--
    b fact_loop

fact_done:
    // Step 4: (a+b)/2 + c!
    adds r0, r0, r3         // r0 = c! + (a+b)/2

    pop {r4, pc}
