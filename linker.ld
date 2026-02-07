ENTRY(_start)

SECTIONS
{
  . = 1M;

  .multiboot ALIGN(8) : { *(.multiboot) }

  .text ALIGN(16) : { *(.text*) }
  .rodata : { *(.rodata*) }
  .data   : { *(.data*) }
  .bss    : { *(.bss*) *(COMMON) }
}
