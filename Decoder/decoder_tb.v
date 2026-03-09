`timescale 1ns/1ps
module decoder_tb();

reg t_a,t_b,t_c;
wire t_d0,t_d1,t_d2,t_d3,t_d4,t_d5,t_d6,t_d7;

decoder gut(
    .A(t_a), .B(t_b), .C(t_c),
    .D0(t_d0), .D1(t_d1), .D2(t_d2), .D3(t_d3),
    .D4(t_d4), .D5(t_d5), .D6(t_d6), .D7(t_d7)
);

initial begin 

$dumpfile("decoder.vcd");
$dumpvars(0,decoder_tb);

$display("A B C | D0 D1 D2 D3 D4 D5 D6 D7");

//Case1
t_a=0; t_b=0; t_c=0; #10;
$display("%b %b %b | %b %b %b %b %b %b %b %b",t_a,t_b,t_c,t_d0,t_d1,t_d2,t_d3,t_d4,t_d5,t_d6,t_d7);

//Case2
t_a=0; t_b=0; t_c=1; #10;
$display("%b %b %b | %b %b %b %b %b %b %b %b",t_a,t_b,t_c,t_d0,t_d1,t_d2,t_d3,t_d4,t_d5,t_d6,t_d7);

//Case3
t_a=0; t_b=1; t_c=0; #10;
$display("%b %b %b | %b %b %b %b %b %b %b %b",t_a,t_b,t_c,t_d0,t_d1,t_d2,t_d3,t_d4,t_d5,t_d6,t_d7);

//Case4
t_a=0; t_b=1; t_c=1; #10;
$display("%b %b %b | %b %b %b %b %b %b %b %b",t_a,t_b,t_c,t_d0,t_d1,t_d2,t_d3,t_d4,t_d5,t_d6,t_d7);

//Case5
t_a=1; t_b=0; t_c=0; #10;
$display("%b %b %b | %b %b %b %b %b %b %b %b",t_a,t_b,t_c,t_d0,t_d1,t_d2,t_d3,t_d4,t_d5,t_d6,t_d7);

//Case6
t_a=1; t_b=0; t_c=1; #10;
$display("%b %b %b | %b %b %b %b %b %b %b %b",t_a,t_b,t_c,t_d0,t_d1,t_d2,t_d3,t_d4,t_d5,t_d6,t_d7);

//Case7
t_a=1; t_b=1; t_c=0; #10;
$display("%b %b %b | %b %b %b %b %b %b %b %b",t_a,t_b,t_c,t_d0,t_d1,t_d2,t_d3,t_d4,t_d5,t_d6,t_d7);

//Case8
t_a=1; t_b=1; t_c=1; #10;
$display("%b %b %b | %b %b %b %b %b %b %b %b",t_a,t_b,t_c,t_d0,t_d1,t_d2,t_d3,t_d4,t_d5,t_d6,t_d7);

$finish;

end
endmodule