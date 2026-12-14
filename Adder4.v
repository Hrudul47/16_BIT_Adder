`timescale 1ns / 1ps 
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/02/2025 04:09:11 PM
// Design Name: 
// Module Name: adder4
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


module adder4(s,cout,a,b,cin);
input[3:0]a,b;
input cin;
output[3:0]s;
output cout;
wire c0,c1,c2;
fulladder FA0(s[0],c0,a[0],b[0],cin);
fulladder FA1(s[1],c1,a[1],b[1],c0);
fulladder FA2(s[2],c2,a[2],b[2],c1);
fulladder FA3(s[3],cout,a[3],b[3],c2);
endmodule
