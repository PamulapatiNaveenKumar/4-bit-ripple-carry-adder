module testbench;

reg [3:0] A, B;
reg Cin;
wire [3:0] Sum;
wire Cout;

reg [4:0] expected;
integer i, j, k;

ripple_carry_adder DUT (
    .A(A),
    .B(B),
    .Cin(Cin),
    .Sum(Sum),
    .Cout(Cout)
);

initial begin
    $monitor("A=%d B=%d Cin=%b Sum=%d Cout=%b",
             A, B, Cin, Sum, Cout);

    for (i = 0; i < 16; i = i + 1) begin
        for (j = 0; j < 16; j = j + 1) begin
            for (k = 0; k < 2; k = k + 1) begin
                A = i;
                B = j;
                Cin = k;
                expected = i + j + k;
                #10;

                if ({Cout, Sum} !== expected)
                    $display("FAIL");
            end
        end
    end

    $display("All test cases completed!");
    $finish;
end

endmodule
