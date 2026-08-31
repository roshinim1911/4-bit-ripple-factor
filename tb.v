module tb_full_adder;

    reg A;
    reg B;
    reg Cin;

    full_adder fa1(
        .A(A),
        .B(B),
        .Cin(Cin),
        .Sum(Sum),
        .Cout(Cout)
    );

    initial begin

        $display("A B Cin | Sum Cout");
        $display("-------------------");
        $dumpfile("full_adder.vcd");
        $dumpvars(0,tb_full_adder);

        A = 0; B = 0; Cin = 0;
        #10;

        A = 0; B = 0; Cin = 1;
        #10;

        A = 0; B = 1; Cin = 0;
        #10;

        A = 0; B = 1; Cin = 1;
        #10;

        A = 1; B = 0; Cin = 0;
        #10;

        A = 1; B = 0; Cin = 1;
        #10;

        A = 1; B = 1; Cin = 0;
        #10;

        A = 1; B = 1; Cin = 1;
        #10;

        $finish;

    end

    always @(A or B or Cin) begin
        #1;
        $display("%b %b  %b  |  %b   %b",
                 A, B, Cin, Sum, Cout);
    end

endmodule