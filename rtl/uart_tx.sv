module uart_tx (
    input  logic       clk,
    input  logic       rst_n,
    input  logic       tick,      //one clock polse of this machin
    input  logic       tx_start,  // start working signal
    input  logic [7:0] tx_data,   // the data 
    output logic       tx,        // out put of the data one by one
    output logic       tx_busy    // busy 1 , not busy 0
);
    typedef enum logic [1:0] {IDLE, START, DATA, STOP} state_t;
    state_t state;
    logic [3:0] tick_cnt;   // count 0 to 15
    logic [2:0] bit_cnt;    // count 0 to 7
    logic [7:0] shift_reg;  // saves the data of the bit you want to transmit


    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state     <= IDLE;
            tick_cnt  <= '0;
            bit_cnt   <= '0;
            shift_reg <= '0;
        end else begin
            case (state)
                IDLE: if (tx_start) begin
                    tick_cnt  <= '0;
                    shift_reg <= tx_data;
                    state     <= START;
                end

                START: if (tick && tick_cnt == 15) begin
                    tick_cnt <= '0;
                    bit_cnt  <= '0;
                    state    <= DATA;
                end else if (tick) begin
                    tick_cnt <= tick_cnt + 1'b1;
                end

                DATA: if (tick && tick_cnt == 15 && bit_cnt == 7) begin
                    tick_cnt <= '0;
                    state    <= STOP;
                end else if (tick && tick_cnt == 15) begin
                    tick_cnt  <= '0;
                    bit_cnt   <= bit_cnt + 1'b1;
                    shift_reg <= shift_reg >> 1;
                end else if (tick) begin
                    tick_cnt  <= tick_cnt + 1'b1;
                end

                STOP: if (tick && tick_cnt == 15) begin
                    state    <= IDLE;
                end else if (tick) begin
                    tick_cnt <= tick_cnt + 1'b1;
                end

                default: state <= IDLE;
            endcase
        end
    end
    assign  tx_busy=(state != IDLE);

    always_comb begin 
        case(state)
        IDLE: tx = 1'b1;
        START: tx = 1'b0;
        DATA: tx = shift_reg[0];
        STOP: tx = 1'b1;
        default: tx = 1'b1;
        endcase
    end


endmodule