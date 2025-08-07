# Cross compiler
CC=arm-none-eabi-g++
AS=arm-none-eabi-as
LD=arm-none-eabi-ld

# Flags
CFLAGS=-mcpu=cortex-m4 -mthumb -Wall -O0 -ffreestanding -nostdlib -fno-exceptions -fno-rtti -c
ASFLAGS=-mcpu=cortex-m4 -mthumb
LDFLAGS=-T linker.ld -nostdlib -static

# Source and build directories
SRC=src
BUILD=build

# Files
STARTUP=$(BUILD)/startup.o
MAIN=$(BUILD)/main.o
LED=$(BUILD)/led.o
ELF=$(BUILD)/led.elf

# Default target
all: $(ELF)

# Create build directory if it doesn't exist
$(BUILD):
	mkdir -p $(BUILD)

# Compile startup
$(STARTUP): startup.s | $(BUILD)
	$(AS) $(ASFLAGS) $< -o $@

# Compile main.cpp
$(MAIN): $(SRC)/main.cpp $(SRC)/led.hpp | $(BUILD)
	$(CC) $(CFLAGS) $< -o $@

# Compile led.cpp
$(LED): $(SRC)/led.cpp $(SRC)/led.hpp | $(BUILD)
	$(CC) $(CFLAGS) $< -o $@

# Link
$(ELF): $(STARTUP) $(MAIN) $(LED)
	$(LD) $(LDFLAGS) $^ -o $@

# Clean
clean:
	rm -rf $(BUILD)

.PHONY: all clean

