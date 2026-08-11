`timescale 1ns/1ps

module integrator_tb;

    parameter WIDTH = 8;

    reg clk;
    reg reset;
    reg [WIDTH-1:0] data_in;
    wire [WIDTH-1:0] data_out;

    integrator #(
        .WIDTH(WIDTH)
    ) uut (
        .clk(clk),
        .reset(reset),
        .data_in(data_in),
        .data_out(data_out)
    );

    // Clock generation
    always #5 clk = ~clk;

    initial begin
        // Initialize signals
        clk = 0;
        reset = 1;
        data_in = 0;

        // Reset
        #10;
        reset = 0;

        // Apply input values
        #10 data_in = 8'd5;
        #10 data_in = 8'd5;
        #10 data_in = 8'd10;
        #10 data_in = 8'd10;
        #10 data_in = 8'd20;

        #20;
        $finish;
    end

    // Monitor output
    initial begin
        $monitor("Time=%0t | Reset=%b | Input=%d | Output=%d",
                 $time, reset, data_in, data_out);
    end

endmodule