module top_module (
    input x,
    input y,
    output z
);

    wire z1, z2, z3, z4;
    wire zor, zand;

    circuit_A A1(x, y, z1);
    circuit_A A2(x, y, z2);

    circuit_B B1(x, y, z3);
    circuit_B B2(x, y, z4);

    assign zor  = z1 | z2;
    assign zand = z3 & z4;

    assign z = zor ^ zand;

endmodule

module circuit_A (
    input x,
    input y,
    output z
);

    assign z = (x ^ y) & x;

endmodule

module circuit_B (
    input x,
    input y,
    output z
);

    assign z = ~(x ^ y);

endmodule
