`timescale 1ns/10ps

module tb_ram_dp;

    // Input signals
    reg write_clk;
    reg read_clk;
    reg write_en;
    reg read_en;

    reg [7:0] write_addr;
    reg [7:0] read_addr;

    reg [31:0] write_data;
    reg [31:0] write_mask;

    // Output signal
    wire [31:0] read_data;

    // Instantiate 32-bit x 256 RAM
    ram_dp #(
        .DataWidth(32),
        .DataDepth(256),
        .AddrWidth(8),
        .MaskEnable(0),
        .VendorImpl("")
    ) uut (
        .write_clk(write_clk),
        .write_en(write_en),
        .write_addr(write_addr),
        .write_data(write_data),
        .write_mask(write_mask),

        .read_clk(read_clk),
        .read_en(read_en),
        .read_addr(read_addr),
        .read_data(read_data)
    );

    // Write clock: 10 ns period
    initial begin
        write_clk = 0;
        forever #5 write_clk = ~write_clk;
    end

    // Read clock: 14 ns period
    initial begin
        read_clk = 0;
        forever #7 read_clk = ~read_clk;
    end

    initial begin

        // Initialize signals
        write_en = 0;
        read_en = 0;
        write_addr = 0;
        read_addr = 0;
        write_data = 0;
        write_mask = 32'hFFFFFFFF;

        $dumpfile("ram_3_1.vcd");
        $dumpvars(0, tb_ram_dp);

        $display("SECTION 3.1 RAM TEST STARTED");

        // TEST 1: Write and read address 5
        @(negedge write_clk);
        write_en = 1;
        write_addr = 8'd5;
        write_data = 32'h12345678;

        @(posedge write_clk);
        #1;

        @(negedge write_clk);
        write_en = 0;

        @(negedge read_clk);
        read_en = 1;
        read_addr = 8'd5;

        @(posedge read_clk);
        #1;

        if (read_data === 32'h12345678)
            $display("PASS: Address 5 = %h", read_data);
        else
            $display("FAIL: Address 5 = %h", read_data);

        // TEST 2: Write and read address 10
        @(negedge write_clk);
        write_en = 1;
        write_addr = 8'd10;
        write_data = 32'hABCDEF12;

        @(posedge write_clk);
        #1;

        @(negedge write_clk);
        write_en = 0;

        @(negedge read_clk);
        read_addr = 8'd10;

        @(posedge read_clk);
        #1;

        if (read_data === 32'hABCDEF12)
            $display("PASS: Address 10 = %h", read_data);
        else
            $display("FAIL: Address 10 = %h", read_data);

        // TEST 3: Write address 40 while reading address 10
        @(negedge write_clk);
        write_en = 1;
        write_addr = 8'd40;
        write_data = 32'h5555AAAA;

        @(negedge read_clk);
        read_addr = 8'd10;

        @(posedge write_clk);
        #1;

        @(negedge write_clk);
        write_en = 0;

        @(posedge read_clk);
        #1;

        if (read_data === 32'hABCDEF12)
            $display("PASS: Independent port access");
        else
            $display("FAIL: Independent port access");

        // TEST 4: Read address 40
        @(negedge read_clk);
        read_addr = 8'd40;

        @(posedge read_clk);
        #1;

        if (read_data === 32'h5555AAAA)
            $display("PASS: Address 40 = %h", read_data);
        else
            $display("FAIL: Address 40 = %h", read_data);

        // Disable read
        @(negedge read_clk);
        read_en = 0;

        $display("--------------------------------");
        $display("SECTION 3.1 TEST COMPLETED");
        $display("--------------------------------");

        #20;
        $finish;

    end

endmodule
