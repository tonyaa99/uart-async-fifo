module baud_gen #(
    parameter int CLK_FREQ = 50_000_000,
    parameter int BAUD_RATE = 115_200,
    parameter int OVERSAMPLE = 16
    ) (
        input logic clk,
        input logic rst_n,
        output logic tick
    );

    localparam int DIVISOR = CLK_FREQ / (BAUD_RATE * OVERSAMPLE);
    logic [$clog2(DIVISOR)-1:0] count;
    always_ff @( posedge clk or negedge rst_n ) begin
        
        if (rst_n == 1'b0) begin
            count <= '0;
            tick <= 1'b0;
            
        end
        
        else if (DIVISOR-1 == count) begin
            tick <= 1'b1;
            count <= '0;
        end
        else begin
            count <= count + 1;
            tick <= 1'b0;
        end
    end


endmodule