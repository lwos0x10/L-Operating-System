; =========================================
; entry32.asm — Multiboot2 32-bit entry
; =========================================

BITS 32
GLOBAL _start
EXTERN kernel_main

; -----------------------------------------
; Multiboot2 Header
; must be in the first 32 KiB of the file
; -----------------------------------------
SECTION .multiboot
ALIGN 8

mb2_header_start:
    dd 0xE85250D6              ; magic (Multiboot2)
    dd 0                       ; architecture (0 = i386)
    dd mb2_header_end - mb2_header_start ; header length
    dd -(0xE85250D6 + 0 + (mb2_header_end - mb2_header_start)) ; checksum

    ; ---- end tag (required)
    dw 0                       ; type = 0
    dw 0                       ; flags
    dd 8                       ; size

mb2_header_end:

; -----------------------------------------
; Code section
; -----------------------------------------
SECTION .text
ALIGN 16

_start:
    ; GRUB gives:
    ;   EAX = 0x36D76289 (Multiboot2 magic)
    ;   EBX = pointer to multiboot2 info structure

    ; stack
    mov esp, stack_top

    push ebx            ; arg2: mb2_info pointer
    push eax            ; arg1: magic
    call kernel_main

.hang:
    cli
    hlt
    jmp .hang

; -----------------------------------------
; BSS / Stack
; -----------------------------------------
SECTION .bss
ALIGN 16

stack_bottom:
    resb 16384          ; 16 KiB stack
stack_top:
