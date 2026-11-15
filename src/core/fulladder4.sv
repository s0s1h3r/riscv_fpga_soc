`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/15/2026 10:16:02 AM
// Design Name: 
// Module Name: fulladder4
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


module fulladder4(
    input logic [3:0] a_i,
    input logic [3:0] b_i,
    input logic carry_i,
    output logic carry_o,
    output logic [3:0] sum_o
    );
    logic [4:0] c;
    
    assign c[0] = carry_i;
    assign carry_o = c[4];
    
    fulladder fulladder_array [3:0](
        .a_i(a_i),
        .b_i(b_i),
        .carry_i(c[3:0]),
        .carry_o(c[4:1]),
        .sum_o(sum_o)
//        .carry_o(c[4:1])
    );
    
endmodule
