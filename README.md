32-bit × 256 True Dual-Port RAM – VLSI Assignment

Project Overview:
This project focuses on studying, simulating, and investigating the read timing of a 32-bit × 256-location True Dual-Port RAM using Verilog HDL.

The RAM has two independent ports:
- Write port for storing data into memory.
- Read port for retrieving data from memory.

The design is simulated using Icarus Verilog and the waveforms are observed using GTKWave.

Tools Used:
- Verilog HDL
- Visual Studio Code
- Icarus Verilog
- GTKWave
- GitHub

RAM Specifications:
Parameter| Value
Data Width| 32 bits
Memory Depth| 256 locations
Address Width| 8 bits
Total Capacity| 8192 bits (1 KB)
RAM Type| True Dual-Port RAM
Read Operation| Synchronous
Write Operation| Synchronous

Project Structure:
study_and_simulate_ram/
│
├── ram_dp.v
├── ram_dp_generic.v
├── README.md
│
├── 3.1_Study_and_Simulate/
│   ├── tb_ram_dp.v
│   ├── ram_3_1.vcd
│   └── waveform_3_1.png
│
├── 3.2_Automatic_Memory_Test/
│   ├── tb_ram_auto.v
│   ├── ram_auto_wave.vcd
│   ├── waveform_3_2.png
│   └── terminal_result_3_2.txt
│
└── 3.3_Read_Timing/
    ├── tb_ram_timing.v
    ├── ram_timing.vcd
    ├── waveform_3_3.png
    └── terminal_result_3_3.txt

3.1 Study and Simulate the RAM:
In this section, the True Dual-Port RAM design is studied and simulated.

The testbench verifies:
- Writing data into a memory location.
- Reading stored data from a memory location.
- Accessing different addresses through the read and write ports.
- Correct operation of both ports.

Expected Result: The RAM successfully stores and retrieves the written data.

3.2 Automatic Memory Test

In this section, an automatic testbench is used to verify the RAM functionality.

The testbench:
1. Writes different data values into all 256 memory locations.
2. Stores the expected values for comparison.
3. Reads data from all 256 locations.
4. Compares the actual output with the expected data.
5. Counts errors, if any.

Expected Result: "ALL TESTS PASSED"

This confirms that all tested memory locations store and return the correct data.

3.3 Investigation of RAM Read Timing:

In this section, the synchronous read timing of the RAM is investigated.

The testbench observes:
- Read clock ("read_clk")
- Read enable ("read_en")
- Read address ("read_addr")
- Read data ("read_data")

When the read enable is high, the RAM updates the registered read data at the active rising edge of the read clock.

When the read enable is low, the read data retains its previous value.

Conclusion: The RAM uses synchronous registered reading with a one-read-clock-edge latency.

Simulation Commands:

Compile the Verilog files using Icarus Verilog.

Section 3.1

iverilog -g2012 -o ram31 ram_dp.v ram_dp_generic.v tb_ram_dp.v
vvp ram31
gtkwave ram_3_1.vcd

Section 3.2

iverilog -g2012 -o ram_auto ram_dp.v ram_dp_generic.v tb_ram_auto.v
vvp ram_auto
gtkwave ram_auto_wave.vcd

Section 3.3

iverilog -g2012 -o ram_timing ram_dp.v ram_dp_generic.v tb_ram_timing.v
vvp ram_timing
gtkwave ram_timing.vcd

Conclusion

The 32-bit × 256-location True Dual-Port RAM was studied and simulated using Verilog HDL.

The functional simulation verified basic read and write operations. The automatic memory testbench checked all 256 memory locations, and the timing investigation demonstrated the synchronous read operation.

The project helped in understanding RAM functionality, memory verification, and synchronous read timing using Verilog simulation tools.



Project: VLSI – True Dual-Port RAM Study and Simulation
HDL: Verilog
Simulation: Icarus Verilog
Waveform Analysis: GTKWave
submitted by:Appana Aruna
submitted to: Dev Chadha
