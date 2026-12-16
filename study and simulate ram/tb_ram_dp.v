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

    // Expected memory values
    reg [31:0] expected [0:255];

    integer i;
    integer errors;

    // RAM module instantiation
    ram_dp #(
        .DataWidth(32),
        .DataDepth(256),
        .AddrWidth(8),
        .MaskEnable(0),
        .InitCount(0),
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

    // Main testing procedure
    initial begin

        errors = 0;

        write_en = 0;
        read_en = 0;
        write_addr = 0;
        read_addr = 0;
        write_data = 0;
        write_mask = 32'hFFFFFFFF;

        $dumpfile("ram_wave.vcd");
        $dumpvars(0, tb_ram_dp);

        $display("================================");
        $display("RAM VERIFICATION STARTED");
        $display("================================");

        // SECTION 3.1 - TEST 1
        // Write and read one address

        $display("TEST 1: Write and read one address");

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

        if (read_data !== 32'h12345678) begin
            $display("FAIL: Address 5");
            errors = errors + 1;
        end
        else begin
            $display("PASS: Address 5 Data=%h", read_data);
        end

        // SECTION 3.1 - TEST 2
        // Write different data to another address

        $display("TEST 2: Write and read another address");

        @(negedge read_clk);
        read_en = 0;

        @(negedge write_clk);
        write_en = 1;
        write_addr = 8'd10;
        write_data = 32'hABCDEF12;

        @(posedge write_clk);
        #1;

        @(negedge write_clk);
        write_en = 0;

        @(negedge read_clk);
        read_en = 1;
        read_addr = 8'd10;

        @(posedge read_clk);
        #1;

        if (read_data !== 32'hABCDEF12) begin
            $display("FAIL: Address 10");
            errors = errors + 1;
        end
        else begin
            $display("PASS: Address 10 Data=%h", read_data);
        end

        // SECTION 3.1 - TEST 3
        // Access different addresses through both ports
        // Port A writes address 40.
        // Port B reads previously written address 10.

        $display("TEST 3: Different addresses through both ports");

        @(negedge write_clk);
        write_en = 1;
        write_addr = 8'd40;
        write_data = 32'h5555AAAA;

        @(negedge read_clk);
        read_en = 1;
        read_addr = 8'd10;

        @(posedge write_clk);
        #1;

        @(negedge write_clk);
        write_en = 0;

        @(posedge read_clk);
        #1;

        if (read_data !== 32'hABCDEF12) begin
            $display("FAIL: Independent port access");
            errors = errors + 1;
        end
        else begin
            $display("PASS: Port A write and Port B read");
        end

        @(negedge read_clk);
        read_en = 0;

        // SECTION 3.2 - AUTOMATIC MEMORY TEST

        $display("--------------------------------");
        $display("AUTOMATIC MEMORY TEST STARTED");

        // STEP 1: Write data into all 256 locations

        $display("Writing data into RAM");

        for (i = 0; i < 256; i = i + 1) begin

            expected[i] = 32'hA5000000 ^ i;

            @(negedge write_clk);

            write_en = 1;
            write_addr = i;
            write_data = expected[i];

            @(posedge write_clk);
            #1;

        end

        @(negedge write_clk);
        write_en = 0;

        // STEP 2: Read and verify all locations

        $display("Reading and verifying RAM");

        for (i = 0; i < 256; i = i + 1) begin

            @(negedge read_clk);

            read_en = 1;
            read_addr = i;

            @(posedge read_clk);
            #1;

            if (read_data !== expected[i]) begin

                $display("FAIL: Address=%d Expected=%h Actual=%h",
                         i, expected[i], read_data);

                errors = errors + 1;

            end
            else begin

                $display("PASS: Address=%d Data=%h",
                         i, read_data);

            end

        end

        // STEP 3: Test read enable

        @(negedge read_clk);
        read_en = 0;

        #1;

        if (read_data !== expected[255]) begin
            $display("FAIL: Read data not retained");
            errors = errors + 1;
        end
        else begin
            $display("PASS: Read data retained when read enable is LOW");
        end

        // FINAL RESULT

        $display("--------------------------------");
        $display("MEMORY TEST COMPLETE");
        $display("Addresses tested: 256");
        $display("Errors: %0d", errors);

        if (errors == 0)
            $display("RESULT: PASS");
        else
            $display("RESULT: FAIL");

        $display("--------------------------------");

        #20;
        $finish;

    end

endmodule
