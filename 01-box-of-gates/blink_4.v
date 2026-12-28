// Chapter 1: the classic blinking LED.
module top (
    input  wire clk,   // the board's 27 MHz clock
    input  wire btn1,
    output wire led,
    output wire [7:0] led_ext
);
    // The clock ticks 27,000,000 times a second,
    // so one second is 27,000,000 ticks.
    parameter ONE_SECOND = 27_000_000;
    parameter ONE_SIXTH_SECOND = ONE_SECOND / 6;

    // 24 bits only count up to 16,777,215. We need 25.
    reg [24:0] ticks = 0;
    reg [7:0]  count = 0;
    reg        on    = 0;

    always @(posedge clk) begin
        if (ticks == (btn1 ? ONE_SECOND - 1 : ONE_SIXTH_SECOND - 1)) begin
            ticks <= 0;
            on    <= ~on;
            count <= count + 1;
        end else begin
            ticks <= ticks + 1;
        end
    end

    // The LED lights up when its pin is LOW.
    assign led = ~on;
    assign led_ext = count;
endmodule
