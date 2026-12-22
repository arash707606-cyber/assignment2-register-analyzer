# Assignment 2 - Register Analyzer

## Overview

This is a NASM x86-64 program for registers addressing modes CPU flags and bitwise operations The results are checked in the SASM debugger The program stores the memory and bitwise results in separate variables

## Registers

RAX RBX RCX and RDX are general-purpose registers They can hold values addresses and results of calculations The smaller registers are parts of the larger ones

| 64-bit | 32-bit | 16-bit | High 8-bit | Low 8-bit |
|---|---|---|---|---|
| RAX | EAX | AX | AH | AL |
| RBX | EBX | BX | BH | BL |
| RCX | ECX | CX | CH | CL |
| RDX | EDX | DX | DH | DL |

The register experiment gave these results:

| Instruction | RAX |
|---|---|
| mov rax, 0x123456789ABCDEF0 | 0x123456789ABCDEF0 |
| mov al, 0x55 | 0x123456789ABCDE55 |
| mov ax, 0x1122 | 0x123456789ABC1122 |
| mov eax, 0xAABBCCDD | 0x00000000AABBCCDD |

AL changes the lowest 8 bits and AX changes the lowest 16 bits In 64-bit mode writing to a 32-bit register also clears the upper 32 bits of its full register

![Initial RAX](docs/screenshots/register_before.webp)
![Subregister values](docs/screenshots/subregister_values.webp)
![After AL](docs/screenshots/register_after_al.webp)
![After AX](docs/screenshots/register_after_ax.webp)
![After EAX](docs/screenshots/register_after_eax.webp)

### Special-purpose registers

| Register | Purpose |
|---|---|
| RIP | Address of the next instruction It changes as the CPU executes instructions |
| RFLAGS | Stores processor flags such as ZF CF SF and OF SASM displays eflags |
| RSP | Points to the top of the stack |
| RBP | Can hold the base address of a stack frame |
| CS | Code segment |
| DS | Data segment |
| SS | Stack segment |
| ES | Extra segment |

In 64-bit mode the traditional CS DS SS and ES segment bases normally do not affect ordinary memory addresses I did not modify these registers RIP and RSP are visible in the debugger screenshots

## Addressing modes

The first operand is the destination and the second is the source in NASM syntax

- Register: `mov rax, rbx` copies the value from RBX to RAX
- Immediate: `mov rcx, 100` and `mov rdx, 0x1234` copy constant values to RCX and RDX
- Direct: `mov rax, [numbers]` reads the first element from memory using its label
- Indirect: `lea rbx, [numbers]` loads the address then `mov rax, [rbx]` reads the value at that address
- Based-indexed: `[rbx + rcx*8]` uses RBX as the base RCX as the index and 8 as the scale
- Displacement: `[rbx + 8]` and `[rbx + 16]` use fixed byte offsets

The effective address is base + index * scale + displacement Each array element is 8 bytes and indexing starts at zero

| Result variable | Value |
|---|---:|
| direct_result | 10 |
| indirect_result | 10 |
| indexed_result | 30 |
| second_result | 20 |
| third_result | 30 |
| fifth_result | 50 |

![Addressing results](docs/screenshots/addressing_results.png)
![Initial data and array in memory](docs/screenshots/initial_memory_values.webp)

## Processor flags

- ZF: set if the result is zero
- CF: set if unsigned arithmetic needs a carry or borrow
- SF: shows the highest bit of the result
- OF: set if a signed result is outside the range of its operand size

| Operation | Result | ZF | CF | SF | OF |
|---|---|---:|---:|---:|---:|
| 25 - 25 | 0 | 1 | 0 | 0 | 0 |
| 3 - 5 (16-bit) | 0xFFFE | 0 | 1 | 1 | 0 |
| 127 + 1 (8-bit) | 0x80 | 0 | 0 | 1 | 1 |

25 - 25 is zero In unsigned 16-bit subtraction 3 - 5 needs a borrow so CF is set The result has its highest bit set so SF is set too As a signed number it is -2 Signed 8-bit numbers go from -128 to 127 Adding 1 to 127 gives 0x80 which represents -128 in signed 8-bit form This is signed overflow not unsigned carry

![Zero flag](docs/screenshots/flags_zero.webp)
![Carry and sign flags](docs/screenshots/flags_carry_sign.webp)
![Overflow flag](docs/screenshots/flags_overflow.webp)

## Bitwise operations

| Operation | A | B | Result | Binary result |
|---|---|---|---|---|
| AND | 0x3C | 0x0F | 0x0C | 00001100 |
| OR | 0x3C | 0x0F | 0x3F | 00111111 |
| XOR | 0x3C | 0x0F | 0x33 | 00110011 |
| NOT | 0x3C | - | 0xC3 | 11000011 |

A = 00111100 and B = 00001111

AND keeps bits that are 1 in both operands (bits 2 and 3) OR sets bits that are 1 in either operand (bits 0 to 5) XOR sets bits that are different (bits 0 1 4 and 5) NOT reverses all 8 bits Bit 0 is the lowest bit

AND OR and XOR clear CF and OF and update ZF SF and PF according to the result; AF is undefined NOT does not change the flags I used AL so the result is one byte

![AND](docs/screenshots/bitwise_and.webp)
![OR](docs/screenshots/bitwise_or.webp)
![XOR](docs/screenshots/bitwise_xor.webp)
![NOT](docs/screenshots/bitwise_not.webp)
![Bitwise results in memory](docs/screenshots/bitwise_memory_results.webp)

## How to run

1. Open SASM and select NASM and x64 in the build settings
2. Open `src/register_analyzer.asm`
3. Build and run the program
4. Start Debug and set breakpoints after important instructions
5. Use the Registers window and GDB commands to check values

For example `x/6gd &direct_result` displays the six 64-bit memory results and `x/4xb &and_result` shows the four byte results in hexadecimal

The program does not print numbers to the console The values are inspected in the debugger

## Reflection

This assignment helped me understand how smaller registers are part of larger registers and how array elements are accessed through memory addresses I also learned that CPU flags show different things about an arithmetic result Bitwise operations can be useful to check set or change specific bits

The debugger was the main challenge especially stopping at the correct instruction and reading the registers and memory Checking the values step by step made it easier to understand the results
