CC      = riscv64-unknown-elf-gcc
OBJCOPY = riscv64-unknown-elf-objcopy
CFLAGS  = -march=rv32i -mabi=ilp32 -nostdlib -ffreestanding -T sw/link.ld

BUILD_DIR = build

.PHONY: all smoke clean

all: smoke

$(BUILD_DIR):
	mkdir -p $(BUILD_DIR)

$(BUILD_DIR)/smoke.elf: sw/tests/smoke.s sw/link.ld | $(BUILD_DIR)
	$(CC) $(CFLAGS) $< -o $@

$(BUILD_DIR)/smoke.hex: $(BUILD_DIR)/smoke.elf
	$(OBJCOPY) -O verilog --verilog-data-width=4 $< $@

smoke: $(BUILD_DIR)/smoke.hex
	iverilog -g2012 -o $(BUILD_DIR)/sim.vvp tb/tb_smoke.v
	vvp $(BUILD_DIR)/sim.vvp

clean:
	rm -rf $(BUILD_DIR)
