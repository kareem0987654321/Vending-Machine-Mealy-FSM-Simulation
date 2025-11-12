module lab3_structural(
    input [1:0] x,
    input init,
    input clk,
    output dispense,
    output [1:0] change,
    output [1:0] q
);

wire [1:0] nq;
wire [1:0] nx;

sn7404_NOT_pins U1(
	.p01(q[1]),
	.p02(nq[1]),
	.p03(q[0]),
	.p04(nq[0]),
	.p05(x[1]),
	.p06(nx[1]),
	.p09(x[0]),
	.p08(nx[0])
);

wire q1_next, U2_2_out, U5_1_out;

sn7408_AND_pins U2(
	.p01(U5_1_out),
	.p02(x[0]),
	.p03(q1_next),
	.p04(q[0]),
	.p05(x[1]),
	.p06(U2_2_out)
);

wire U3_1_out, U3_2_out, U3_3_out, U3_4_out;

sn7408_AND_pins U3(
	.p01(nq[1]),
	.p02(nq[0]), 
	.p03(U3_1_out),
	.p04(U3_1_out),
	.p05(x[0]),
	.p06(U3_2_out),
	.p09(q[0]),
	.p10(nx[1]),
	.p08(U3_3_out),
	.p13(U3_3_out),
	.p12(nx[0]),
	.p11(U3_4_out)
);

wire U4_1_out, U4_4_out;

sn7408_AND_pins U4(
	.p01(nx[1]),
	.p02(nx[0]),
	.p03(U4_1_out),
	.p04(U4_1_out),
	.p05(q[1]),
	.p06(dispense),
	.p09(x[1]),
	.p10(q[1]),
	.p08(change[1]),
	.p13(q[1]),
	.p12(x[0]),
	.p11(U4_4_out)
);

wire q0_next;

sn7432_OR_pins U5(
	.p01(q[0]),
	.p02(q[1]),
	.p03(U5_1_out),
	.p04(U3_2_out),
	.p05(U3_4_out),
	.p06(q0_next),
	.p10(U4_4_out),
	.p09(U2_2_out),
	.p08(change[0])
);

sn7474_DFF_pins U6(
	.p01(init),
	.p02(q0_next),
	.p03(clk),
	.p04(1'b1),
	.p05(q[0]),
	.p09(q[1]),
	.p10(1'b1),
	.p11(clk),
	.p12(q1_next),
	.p13(init)
);








endmodule
