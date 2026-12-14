`timescale 1ns / 1ps  
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/02/2025 04:34:17 PM
// Design Name: 
// Module Name: fulladder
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


module fulladder(sum,c,X,Y,cin);
input X,Y,cin;
output sum,c;
wire w1,w2,w3;
xor g1(sum,X,Y,cin);
xor g2(w1,X,Y);
and g3(w2,X,Y);
and g4(w3,w1,cin);
or g5(c,w3,w2);
endmodule
