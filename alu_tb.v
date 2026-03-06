module alu_tb;

reg [7:0] A;
reg [7:0] B;
reg [3:0] sel;
wire [15:0] result;

alu_8bit uut(
    .A(A),
    .B(B),
    .sel(sel),
    .result(result)
);

initial begin

A = 8'd10; 
B = 8'd5;

sel = 4'b0000; #10;   // Addition
sel = 4'b0001; #10;   // Subtraction
sel = 4'b0010; #10;   // AND
sel = 4'b0011; #10;   // OR
sel = 4'b0100; #10;   // XOR
sel = 4'b0101; #10;   // Multiply
sel = 4'b0110; #10;   // Shift left
sel = 4'b0111; #10;   // Shift right

$finish;

end

endmodule