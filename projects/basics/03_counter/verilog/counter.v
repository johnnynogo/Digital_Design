module counter (
    input  wire       clk,
    input  wire       rst,     // synchronous, active high
    input  wire       en,
    input  wire       up,      // 1 = count up, 0 = count down
    output reg  [3:0] q
);
    always @(posedge clk) begin
        if (rst)
            q <= 4'd0;
        else if (en)
            q <= up ? q + 4'd1 : q - 4'd1;
    end
endmodule
