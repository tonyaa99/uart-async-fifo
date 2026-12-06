`timescale 1ns/1ps

module tb_baud_gen;

    // 1. parameters and signals woking with
    localparam int CLK_FREQ   = 50_000_000;
    localparam int BAUD_RATE  = 115_200;
    localparam int OVERSAMPLE = 16;

    logic clk = 1'b0;
    logic rst_n;
    logic tick;


    // 2. conect to the module
    baud_gen #(.CLK_FREQ (CLK_FREQ),
                .BAUD_RATE (BAUD_RATE),
                .OVERSAMPLE (OVERSAMPLE)
                ) dut (
                    .clk (clk),
                    .rst_n (rst_n),
                    .tick (tick)
                );


    // 3. clk generator
    always #10 clk = ~clk; // T=20

    // 4. check 
    initial begin
        $dumpfile("baud_gen.vcd");
        $dumpvars(0, tb_baud_gen);
        rst_n = 1'b0;
        #25;
        rst_n = 1'b1;
        #2000;
        $finish;

    end
endmodule