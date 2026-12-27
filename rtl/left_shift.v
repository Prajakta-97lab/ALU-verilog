module left_shift(
input [3:0] A,
input [2:0] opcode,
output [7:0] result
);
assign result = (opcode == 3'b100) ? {3'b000, A, 1'b0} : 8'b00000000;  //opcode is checked, if yes than 4'b0000 is concatenated after the left shift to produce 8 bit output
endmodule