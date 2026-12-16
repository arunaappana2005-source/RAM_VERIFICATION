Dual-Port RAM Design and Verification

Project Objective:
Design and verify a 32-bit True Dual-Port RAM with 256 memory locations.

Design Specifications:
- Data Width: 32 bits
- Memory Depth: 256 locations
- Address Width: 8 bits
- Port A: Write operation
- Port B: Read operation

Files Included:

- "ram_dp.v" – Main dual-port RAM module.
- "ram_dp_generic.v" – Generic RAM implementation.
- "tb_ram_dp.v" – Verilog testbench.
- "ram_wave.vcd" – Simulation waveform.
- "verification_result.png" – Waveform screenshot.
- "terminal_result.png" – Simulation terminal output.

Verification:
The testbench verifies:
1. Writing data into all 256 memory locations.
2. Reading and checking stored data.
3. Read enable functionality.
4. Data retention when read enable is LOW.

Simulation Result:
ALL TESTS PASSED

Errors: 0
