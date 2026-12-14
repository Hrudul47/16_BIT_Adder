`timescale 1ns / 1ps 
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/02/2025 03:47:49 PM
// Design Name: 
// Module Name: Alu_tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module Alu_tb();
reg [15:0]X,Y;
wire S,Z,P,O;
wire[15:0]sum;
wire c;
ALUadder dut (sum,c,X,Y,S,Z,P,O);
initial begin
$dumpfile("ALUadder");
$dumpvars(0,Alu_tb);
$monitor($time,"Sum=%h,X=%h,Y=%h,c=%b,s=%b,z=%b,p=%b,o=%b",sum,X,Y,c,S,Z,P,O);
 X=16'h8fff;Y=16'h8000;
#10 X=16'hfffe;Y=16'h0002;
#10 X=16'haaaa;Y=16'h5555;
#10 $finish;
end
endmodule
