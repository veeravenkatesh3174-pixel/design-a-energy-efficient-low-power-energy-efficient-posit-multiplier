`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    21:24:23 01/30/2020 
// Design Name: 
// Module Name:    fa 
// Project Name: 
// Target Devices: 
// Tool versions: 
// Description: 
//
// Dependencies: 
//
// Revision: 
// Revision 0.01 - File Created
// Additional Comments: 
//
//////////////////////////////////////////////////////////////////////////////////
module FA(a,b,cin,s,cout);
input a,b,cin;
output s,cout;
assign s=a^b^cin;
assign cout=(a&b)|(cin&b)|(a&cin);
endmodule
/////////////////////////////

module RCA_NBIT(a,b,cin,sum,cout);
parameter N=8;
input [N-1:0] a,b;
input  cin;
output [N-1:0] sum;
output cout;
wire [N:0] C;
	
	assign C[0]=cin;
	assign cout=C[N];
	genvar i;
	
   generate 
   for(i=0;i<=N-1;i=i+1)
     begin: aa
       FA b1(a[i],b[i],C[i],sum[i],C[i+1]);
     end
   endgenerate

endmodule 
