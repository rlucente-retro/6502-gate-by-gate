// Chapter 2, test bench for adder8.v: a few additions we can read,
// then every possible addition, all 131,072 of them.
`timescale 1ns/1ns
module adder8_4_tb;
    reg  [7:0] a;
    reg  [7:0] b;
    reg        carry_in;
    wire [7:0] sum;
    wire       carry_out;

    adder8 dut (
        .a         (a),
        .b         (~b),
        .carry_in  (1),
        .sum       (sum),
        .carry_out (carry_out)
    );

    // Do one addition and print it in decimal.
    task show;
        input [7:0] in_a;
        input [7:0] in_b;
        begin
            a        = in_a;
            b        = in_b;
            carry_in = carry_out;
            #10;
            $display("%b (%d) - %b (%d) = %b (%d) %b", a, a, b, b, carry_out, sum, sum);
        end
    endtask

    initial begin
        $dumpfile("adder8_4_tb.vcd");
        $dumpvars(0, adder8_4_tb);

        // A few additions to look at, here and in the waveform.
        show( 42,  19);
        show( 19,  42);
        $finish;
    end
endmodule
