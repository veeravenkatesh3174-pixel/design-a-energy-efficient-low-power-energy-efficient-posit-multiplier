`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:   
// Design Name: 
// Module Name:     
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
module LEFT_SHIFTER(A,B,P);
parameter N=8;
input  [N-1:0]A,B;
output [N+N-1:0]P;

wire [N-1:0]T[0:N-1];
wire [N-1:0]sum1[0:N-1];
wire [N-1:0]cout1;

  genvar i,j;	
  generate
  for(j=0;j<=N-1;j=j+1)
   for(i=0;i<=N-1;i=i+1)
   begin: AND_GATES
	  assign T[j][i]=A[i]&B[j];
   
	end
  endgenerate
	
RCA_NBIT #(N) R1({1'b0,T[0][N-1:1]},T[1],1'b0,sum1[0],cout1[0]);
	//assign P[1]=sum1[0][0];

  genvar ii;
  generate
  for(ii=0;ii<=N-3;ii=ii+1)
  begin: RCAADDER
   RCA_NBIT #(N) R2({cout1[ii],sum1[ii][N-1:1]},T[ii+2],1'b0,sum1[ii+1],cout1[ii+1]);
	assign P[ii+1]=sum1[ii][0];
  end
  endgenerate


   //RCA_NBIT #(N) R2({cout1,sum1[3:1]},T[2],1'b0,sum2,cout2);
   //RCA_NBIT #(N) R3({cout2,sum2[3:1]},T[3],1'b0,sum3,cout3);
assign P[0]=T[0][0];
//assign P[1]=sum1[0][0];
//assign P[2]=sum1[1][0];

assign P[N+N-2:N-1]=sum1[N-2];
assign P[N+N-1]=cout1[N-2];

endmodule
