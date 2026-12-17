module full_adder(
    input A, B, Cin,
    output Sum, Cout
);

assign Sum = A ^ B ^ Cin;
assign Cout = (A & B) | (B & Cin) | (A & Cin);

endmodule

module ripple_carry_adder(
    input [3:0] A, B,
    input Cin,
    output [3:0] Sum,
    output Cout
);

wire [3:0] C;

full_adder FA0(A[0], B[0], Cin, Sum[0], C[0]);
full_adder FA1(A[1], B[1], C[0], Sum[1], C[1]);
full_adder FA2(A[2], B[2], C[1], Sum[2], C[2]);
full_adder FA3(A[3], B[3], C[2], Sum[3], Cout);

endmodule
