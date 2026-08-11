// Digital Integrator
// Accumulates the input value on every rising edge of the clock.

module integrator #(
    parameter WIDTH = 8
)(
    input  wire                 clk,
    input  wire                 reset,
    input  wire [WIDTH-1:0]     data_in,
    output reg  [WIDTH-1:0]     data_out
);

always @(posedge clk) begin
    if (reset)
        data_out <= {WIDTH{1'b0}};
    else
        data_out <= data_out + data_in;
end

endmodule