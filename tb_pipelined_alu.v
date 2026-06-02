`timescale 1ns/1ps

module tb_pipelined_alu;

    reg clk;
    reg rst;
    reg [31:0] A;
    reg [31:0] B;
    reg [3:0] ALU_Sel;
    wire [31:0] Result;

    pipelined_alu DUT (
        .clk(clk),
        .rst(rst),
        .A(A),
        .B(B),
        .ALU_Sel(ALU_Sel),
        .Result(Result)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        rst = 1;
        A = 0;
        B = 0;
        ALU_Sel = 0;

        #10 rst = 0;

        A = 32'd15; B = 32'd10; ALU_Sel = 4'b0000; #20;
        A = 32'd20; B = 32'd5;  ALU_Sel = 4'b0001; #20;
        A = 32'hF0F0F0F0; B = 32'h0F0F0F0F; ALU_Sel = 4'b0010; #20;
        ALU_Sel = 4'b0011; #20;
        ALU_Sel = 4'b0100; #20;
        ALU_Sel = 4'b0101; #20;
        A = 32'd8; B = 0; ALU_Sel = 4'b0110; #20;
        ALU_Sel = 4'b0111; #20;
        A = 32'd5; B = 32'd10; ALU_Sel = 4'b1000; #20;

        $finish;
    end

    initial begin
        $monitor("Time=%0t A=%d B=%d ALU_Sel=%b Result=%d",
                 $time, A, B, ALU_Sel, Result);
    end

endmodule
