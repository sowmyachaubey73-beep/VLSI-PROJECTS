`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/25/2026 10:20:54 AM
// Design Name: 
// Module Name: ALU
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


module ALU(
    input      [7:0] a, b,
    input      [2:0] op,
    output reg [7:0] y,
    output reg       carry,   // borrow for subtract
    output           zero
);
 always @(*) begin
        carry = 1'b0;
        case (op)
            3'd0: {carry, y} = a + b;
            3'd1: {carry, y} = a - b;
            3'd2: y = a & b;
            3'd3: y = a | b;
            3'd4: y = a ^ b;
            3'd5: y = (a < b);       // unsigned compare
            3'd6: y = a << b[2:0];
            3'd7: y = a >> b[2:0];
        endcase
    end
    assign zero = (y == 8'd0);
endmodule

