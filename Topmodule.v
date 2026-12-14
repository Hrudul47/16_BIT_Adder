`timescale 1ns / 1ps 
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/02/2025 03:24:10 PM
// Design Name: 
// Module Name: 16bit_adder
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


module ALUadder(Z,cout,X,Y,sign,zero,parity,overflow);
input[15:0] X,Y;
input sign,zero,parity,overflow;
output[15:0] Z;
output cout;
wire c0,c1,c2;
adder4 A0(Z[3:0],c0,X[3:0],Y[3:0],1'b0);
adder4 A1(Z[7:4],c1,X[7:4],Y[7:4],c0);
adder4 A2(Z[11:8],c2,X[11:8],Y[11:8],c1);
adder4 A3(Z[15:12],cout,X[15:12],Y[15:12],c2);
assign sign =Z[15];
assign zero =~|Z;
assign parity =~^Z;
assign overflow=(X[15]&Y[15]&~Z[15])|(~X[15]&~Y[15]&Z[15]);
endmodule
