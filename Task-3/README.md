# Task-3: Multi-Register GPIO IP with Software Control

## 1. Objective
Design and integrate a 32-bit GPIO IP with multiple memory-mapped registers for software-controlled GPIO operation.

## 2. GPIO Register Map

| Offset | Register | Description |
|---|---|---|
| 0x00 | GPIO_DATA | GPIO output data |
| 0x04 | GPIO_DIR | GPIO direction control |
| 0x08 | GPIO_READ | GPIO pin readback |

## 3. Direction Control
- DIR bit = 1: Output
- DIR bit = 0: Input

## 4. Implementation
- Designed a multi-register GPIO IP using Verilog.
- Implemented DATA, DIR and READ registers.
- Integrated GPIO IP with the RISC-V SoC using memory-mapped I/O.
- Created C firmware for GPIO validation.

## 5. Simulation Results
- DATA register test: PASSED
- DIR output test: PASSED
- Input read test: PASSED
- Mixed GPIO test: PASSED

## 6. Validation
Standalone GPIO simulation and RISC-V SoC simulation completed successfully.

Hardware validation has not been performed as part of this submission.
