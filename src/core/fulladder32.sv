`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/15/2026 01:42:53 PM
// Design Name: 
// Module Name: fulladder32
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


module fulladder32(
    input logic [31:0] a_i,
    input logic [31:0] b_i,
    input logic carry_i,
    output logic carry_o,
    output logic [31:0] sum_o
    );
    
    logic [8:0] c;
    assign c[0] = carry_i;
    assign carry_o = c[8];
    
    fulladder4 fulladder_array[7:0] (
        .a_i(a_i),
        .b_i(b_i),
        .carry_i(c[7:0]),
        .carry_o(c[8:1]),
        .sum_o(sum_o)
     );
endmodule
