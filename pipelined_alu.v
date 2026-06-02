module pipelined_alu (
    input clk,
    input rst,
    input [31:0] A,
    input [31:0] B,
    input [3:0] ALU_Sel,
    output reg [31:0] Result
);

// Stage-1 Registers
reg [31:0] A_reg, B_reg;
reg [3:0] ALU_Sel_reg;

// Stage-2 Register
reg [31:0] ALU_Out;

// Stage 1: Input Latching
always @(posedge clk or posedge rst)
begin
    if(rst)
    begin
        A_reg <= 32'b0;
        B_reg <= 32'b0;
        ALU_Sel_reg <= 4'b0;
    end
    else
    begin
        A_reg <= A;
        B_reg <= B;
        ALU_Sel_reg <= ALU_Sel;
    end
end

// Stage 2: ALU Execution
always @(posedge clk or posedge rst)
begin
    if(rst)
        ALU_Out <= 32'b0;
    else
    begin
        case(ALU_Sel_reg)
            4'b0000: ALU_Out <= A_reg + B_reg;
            4'b0001: ALU_Out <= A_reg - B_reg;
            4'b0010: ALU_Out <= A_reg & B_reg;
            4'b0011: ALU_Out <= A_reg | B_reg;
            4'b0100: ALU_Out <= A_reg ^ B_reg;
            4'b0101: ALU_Out <= ~(A_reg | B_reg);
            4'b0110: ALU_Out <= A_reg << 1;
            4'b0111: ALU_Out <= A_reg >> 1;
            4'b1000: ALU_Out <= (A_reg < B_reg) ? 32'd1 : 32'd0;
            default: ALU_Out <= 32'b0;
        endcase
    end
end

// Stage 3: Output Register
always @(posedge clk or posedge rst)
begin
    if(rst)
        Result <= 32'b0;
    else
        Result <= ALU_Out;
end

endmodule
