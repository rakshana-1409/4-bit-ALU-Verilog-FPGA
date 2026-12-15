`timescale 1ns/1ps
module alu_4bit_tb;
reg [3:0]A;
reg [3:0]B;
reg [2:0]sel;
wire [3:0]Y;

alu_4bit uut(
.A(A),
.B(B),
.sel(sel),
.Y(Y));

initial 
begin

A=4'b1100;
B=4'b0011;
sel=3'b000;
#10;

A=4'b1010;
B=4'b0011;
sel=3'b001;
#10;

A=4'b1010;
B=4'b1100;
sel=3'b010;
#10;

A=4'b1010;
B=4'b1100;
sel=3'b011;
#10;

A=4'b1010;
B=4'b1100;
sel=3'b100;
#10;

A=4'b1010;
B=4'b0000;
sel=3'b101;
#10;

A=4'b1010;
B=4'b1100;
sel=3'b110;
#10;

A=4'b1010;
B=4'b1100;
sel=3'b111;
#10;

$finish;

end

initial begin
    $monitor("Time=%0t A=%b B=%b SEL=%b Y=%b",
    $time,A,B,sel,Y);
        
end
endmodule
