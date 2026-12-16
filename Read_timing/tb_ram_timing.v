`timescale 1ns/1ps

module tb_ram_timing;

    reg write_clk = 0;
    reg read_clk = 0;

    reg write_en = 0;
    reg read_en = 0;

    reg [7:0] write_addr = 0;
    reg [7:0] read_addr = 0;

    reg [31:0] write_data = 0;
    wire [31:0] read_data;

    ram_dp #(
        .DataWidth(32),
        .DataDepth(256),
        .AddrWidth(8),
        .MaskEnable(0),
        .VendorImpl("")
    ) dut (
        .write_clk(write_clk),
        .write_en(write_en),
        .write_addr(write_addr),
        .write_data(write_data),
        .read_clk(read_clk),
        .read_en(read_en),
        .read_addr(read_addr),
        .read_data(read_data)
    );

    always #5 write_clk = ~write_clk;
    always #7 read_clk = ~read_clk;

    initial begin
        $dumpfile("ram_timing.vcd");
        $dumpvars(0, tb_ram_timing);

        $display("RAM READ TIMING TEST STARTED");

        // Write data into address 5
        @(negedge write_clk);
        write_en = 1;
        write_addr = 8'd5;
        write_data = 32'h12345678;

        @(posedge write_clk);
        @(negedge write_clk);
        write_en = 0;

        // Apply read request
        @(negedge read_clk);
        read_en = 1;
        read_addr = 8'd5;

        $display("Read request applied at time %0t", $time);

        // Wait for next rising edge of read clock
        @(posedge read_clk);
        #1;

        $display("Read data available at time %0t", $time);
        $display("Read data = %h", read_data);

        if (read_data === 32'h12345678)
            $display("PASS: Synchronous read operation");
        else
            $display("FAIL: Incorrect read data");

        // Disable reading and observe that output holds
        @(negedge read_clk);
        read_en = 0;

        $display("Read enable disabled at time %0t", $time);
        $display("Read data remains = %h", read_data);

        #10;
        $display("RAM READ TIMING TEST COMPLETED");

        $finish;
    end

endmodule
