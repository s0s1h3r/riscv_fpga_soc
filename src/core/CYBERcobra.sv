`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/09/2026 05:21:32 AM
// Design Name: 
// Module Name: CYBERcobra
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


module CYBERcobra(
        input logic clk_i,
        input logic rst_i,
        input logic [15:0] sw_i,
        input logic [31:0] out_o
    );
    
    // счетчик команд и все вспомогательные провода
    logic [31:0] pc;
    logic [31:0] instr;
    
    logic [31:0] rd1, rd2;
    logic [31:0] alu_result;
    logic alu_flag;
    
    logic [31:0] wd;
    logic we;
    
    logic [31:0] pc_step;
    
    // поля инструкций
    logic j;
    logic b;
    logic [29:28] ws;
    logic [27:23] alu_op;
    logic [22:18] ra1;
    logic [17:13] ra2;
    logic [4:0] wa;
    logic [31:0] rf_const;
    
    assign j = instr[31];
    assign b = instr[30];
    assign ws = instr[29:28];
    assign alu_op = instr[27:23];
    assign ra1 = instr[22:18];
    assign ra2 = instr[17:13];
    assign wa = instr[4:0];
    assign rf_const = {{9{instr[27]}}, instr[27:5]};
    
    logic [31:0] offset;
    assign offset = {{22{instr[12]}}, instr[12:5], 2'b00};
    
    logic [31:0] sw_e;
    assign sw_e = {{16{sw_i[15]}}, sw_i[15:0]};
    
    //экземлляры
    instr_mem imem (
        .read_addr_i(pc),
        .read_data_o(instr)
    );
    
    assign we = ~(j | b);
    
    register_file rf (
        .clk_i(clk_i),
        .write_enable_i(we),
        .read_addr1_i(ra1),
        .read_addr2_i(ra2),
        .write_addr_i(wa),
        .write_data_i(wd),
        .read_data1_o(rd1),
        .read_data2_o(rd2)
    );
    
    alu amamam (
        .a_i(rd1),
        .b_i(rd2),
        .alu_op_i(alu_op),
        .flag_o(alu_result),
        .result_o(alu_flag)
    );
    
    always_comb begin
        case (ws)
            2'd0: wd = rf_const;
            2'd1: wd = alu_result;
            2'd2: wd = sw_e;
            default: wd = 32'd0;
        endcase
    end
    
    // логика оставшаяся
    assign pc_step = (j | (b & alu_flag)) ? offset : 32'd4;
    
    always_ff @(posedge clk_i) begin
        if(rst_i) 
            pc <= 32'd0;
        else
            pc <= pc + pc_step;
    end
    
    assign out_o = rd1;
    
endmodule
