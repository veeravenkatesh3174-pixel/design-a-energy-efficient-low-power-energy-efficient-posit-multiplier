`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   01:54:01 05/02/2021
// Design Name:   posit_mult
// Module Name:   C:/Users/VAMSHI/Documents/temp/AAAA/posit_mult_tb.v
// Project Name:  AAAA
// Target Device:  
// Tool versions:  
// Description: 
//
// Verilog Test Fixture created by ISE for module: posit_mult
//
// Dependencies:
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
////////////////////////////////////////////////////////////////////////////////

module posit_mult_tb;
parameter N=8;
	// Inputs
	reg [N-1:0] in1;
	reg [N-1:0] in2;
	reg start;

	// Outputs
	wire [N+N-1:0] Product;

	// Instantiate the Unit Under Test (UUT)
	posit_mult uut (
		.in1(in1), 
		.in2(in2), 
		.start(start), 
		.Product(Product)
	);

	initial begin
		// Initialize Inputs
		in1 = 75;
		in2 = 19;
		start = 1;

		// Wait 100 ns for global reset to finish
		#100;
			in1 = 30;
            in2 = 19;
            start = 1;
    
            // Wait 100 ns for global reset to finish
            #100;
        
		// Add stimulus here

	end
      
endmodule

