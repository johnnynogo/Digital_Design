`timescale 1ns/1ps
module counter_tb;
    reg        clk = 0;
    reg        rst = 1;
    reg        en  = 0;
    reg        up  = 1;
    wire [3:0] q;

    counter dut (.clk(clk), .rst(rst), .en(en), .up(up), .q(q));

    always #5 clk = ~clk;          // 10 ns period

    initial begin
        $dumpfile("counter_tb.vcd");
        $dumpvars(0, counter_tb);

        #12 rst = 0;
        en = 1;
        #200 up = 0;               // count down for a while
        #100 en = 0;               // hold
        #30  $finish;
    end

    initial
        $monitor("t=%0t rst=%b en=%b up=%b q=%0d", $time, rst, en, up, q);
endmodule
