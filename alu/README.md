# 8-bit ALU (Verilog)

Combinational ALU with carry/borrow and zero flags.

| op | Operation |
|----|-----------|
| 0 | Add |
| 1 | Subtract |
| 2 | AND |
| 3 | OR |
| 4 | XOR |
| 5 | Unsigned less-than |
| 6 | Shift left |
| 7 | Shift right |

## Verification
Self-checking testbench with 32 edge cases and 1,000 random tests.
All tests passed in Vivado 2025.1 (XSim).

To run: simulate `tb_alu`, then type `run all` in the Tcl console.

![Test result](docs/test_pass.png)
![Waveform](docs/waveform.png)