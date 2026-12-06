`timescale 1ns/1ps

module tb_uart_tx;

    logic clk = 1'b0;
    logic rst_n;
    logic tick;
    logic tx_start;
    logic [7:0] tx_data;
    logic tx;
    logic tx_busy;


    // 2. conect to the module
    baud_gen  dut_gen (
                    .clk (clk),
                    .rst_n (rst_n),
                    .tick (tick)
                    );


    uart_tx dut_tx (.clk (clk),
            .rst_n (rst_n),
            .tick     (tick),
            .tx_start (tx_start),
            .tx_data  (tx_data),
            .tx       (tx),
            .tx_busy  (tx_busy));


    // 3. clk generator
    always #10 clk = ~clk; // T=20

    // 4. check 
    initial begin
        $dumpfile("uart_tx.vcd");
        $dumpvars(0, tb_uart_tx);
        rst_n = 1'b0;
        tx_start = 1'b0;
        tx_data = '0;
        #25;
        rst_n = 1'b1;
        tx_data = 8'b10101010;
        tx_start = 1'b1;
        #20
        tx_start = 1'b0;
        #100_000;
        tx_data = 8'b11111111;
        tx_start = 1'b1;
        #20
        tx_start = 1'b0;
        #100_000;
        $finish;
    end 
endmodule