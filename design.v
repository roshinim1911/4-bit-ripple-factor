module half_adder(input A,input B,output Sum,output Carry);
    xor (Sum, A, B);
    and (Carry, A, B);

endmodule

module full_adder( input A, input B, input Cin, output Sum, output Cout);

    half_adder ha1(
        .A(A),
        .B(B),
        .Sum(sum1),
        .Carry(carry1)
    );

    half_adder ha2(
        .A(sum1),
        .B(Cin),
        .Sum(Sum),
        .Carry(carry2)
    );

    or (Cout, carry1, carry2);

endmodule


module ripple_carry_adder_4bit(
    input [3:0] A,
    input [3:0] B,
    input Cin,
    output [3:0] Sum,
    output Cout
);

    wire C1;
    wire C2;
    wire C3;
    full_adder fa1(
        .A(A[0]),
        .B(B[0]),
        .Cin(Cin),
        .Sum(Sum[0]),
        .Cout(C1)
    );
    full_adder fa2(
        .A(A[1]),
        .B(B[1]),
        .Cin(C1),
        .Sum(Sum[1]),
        .Cout(C2)
    );

    full_adder fa3(
        .A(A[2]),
        .B(B[2]),
        .Cin(C2),
        .Sum(Sum[2]),
        .Cout(C3)
    );

    full_adder fa4(
        .A(A[3]),
        .B(B[3]),
        .Cin(C3),
        .Sum(Sum[3]),
        .Cout(Cout)
    );

endmodule