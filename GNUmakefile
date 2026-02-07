# -------- Toolchain --------
ARCH ?= i686
CC   := $(ARCH)-elf-gcc
LD   := $(ARCH)-elf-gcc
AS   := nasm

# -------- Paths --------
SRC_DIR   := src
BUILD     := build
OBJ_DIR   := $(BUILD)/obj
ISO_ROOT  := $(BUILD)/iso_root
ISO_IMG   := $(BUILD)/myos.iso
KERNEL    := $(BUILD)/kernel.elf

LINKER    := linker.ld
GRUB_CFG  := $(SRC_DIR)/boot/grub/grub.cfg

# -------- Flags --------
CFLAGS  := -ffreestanding -nostdlib -fno-builtin -Wall -Wextra -O2 -I$(SRC_DIR)
LDFLAGS := -T $(LINKER) -ffreestanding -nostdlib
NASMFLAGS_ELF32 := -f elf32

# -------- Auto-discovery (GNU make + bash) --------
# Find all .c and .asm under src/
C_SRCS   := $(shell find $(SRC_DIR) -type f -name '*.c')
ASM_SRCS := $(shell find $(SRC_DIR) -type f -name '*.asm')

# Map src/.../file.c   -> build/obj/.../file.o
# Map src/.../file.asm -> build/obj/.../file.o
C_OBJS   := $(patsubst $(SRC_DIR)/%.c,$(OBJ_DIR)/%.o,$(C_SRCS))
ASM_OBJS := $(patsubst $(SRC_DIR)/%.asm,$(OBJ_DIR)/%.o,$(ASM_SRCS))
OBJS     := $(C_OBJS) $(ASM_OBJS)

# -------- Default --------
.PHONY: all iso run clean print
all: $(KERNEL)

# -------- Build rules --------
# Ensure obj subdirs exist per-file
$(OBJ_DIR)/%.o: $(SRC_DIR)/%.c
	@mkdir -p $(dir $@)
	$(CC) $(CFLAGS) -c $< -o $@

$(OBJ_DIR)/%.o: $(SRC_DIR)/%.asm
	@mkdir -p $(dir $@)
	$(AS) $(NASMFLAGS_ELF32) $< -o $@

$(KERNEL): $(OBJS) $(LINKER)
	@mkdir -p $(BUILD)
	$(LD) $(LDFLAGS) $(OBJS) -o $@

# -------- ISO (GRUB) --------
iso: $(ISO_IMG)

$(ISO_IMG): $(KERNEL) $(GRUB_CFG)
	@mkdir -p $(ISO_ROOT)/boot/grub
	cp $(KERNEL)  $(ISO_ROOT)/boot/kernel.elf
	cp $(GRUB_CFG) $(ISO_ROOT)/boot/grub/grub.cfg
	grub-mkrescue -o $(ISO_IMG) $(ISO_ROOT)

run: iso
	qemu-system-i386 -cdrom $(ISO_IMG)

clean:
	rm -rf $(BUILD)

# Debug helper: see what files are picked up
print:
	@echo "C_SRCS:";   printf "  %s\n" $(C_SRCS)
	@echo "ASM_SRCS:"; printf "  %s\n" $(ASM_SRCS)
	@echo "OBJS:";     printf "  %s\n" $(OBJS)
