module stream_regslice #(
    parameter int unsigned DATA_WIDTH = 32
)(
    input  logic                  clk,
    input  logic                  rst_n,

    input  logic [DATA_WIDTH-1:0] in_data_i,
    input  logic                  in_valid_i,
    output logic                  in_ready_o,

    output logic [DATA_WIDTH-1:0] out_data_o,
    output logic                  out_valid_o,
    input  logic                  out_ready_i
);

    logic [DATA_WIDTH-1:0] data_q;
    logic                  full_q;

    logic                  write_en;
    logic                  read_en;

    // Interface signals
    assign in_ready_o  = rst_n && (!full_q || out_ready_i);
    assign out_valid_o = rst_n && full_q;
    assign out_data_o  = data_q;

    // Handshake detection
    assign write_en = in_valid_i && in_ready_o;
    assign read_en  = out_valid_o && out_ready_i;

    // Register update
    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            full_q <= 1'b0;
        end
        else if (write_en) begin
            data_q <= in_data_i;
            full_q <= 1'b1;
        end
        else if (read_en) begin
            full_q <= 1'b0;
        end
    end

endmodule
