`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/25/2026 10:29:03 AM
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


`timescale 1ns/1ps
module tb_ALU;
    reg  [7:0] a, b;
    reg  [2:0] op;
    wire [7:0] y;
    wire       carry, zero;
    reg  [8:0] exp;
    integer    i, errors = 0;

    alu dut (.a(a), .b(b), .op(op), .y(y), .carry(carry), .zero(zero));

    task check;
        begin
            #10;
            case (op)
                3'd0: exp = a + b;
                3'd1: exp = a - b;
                3'd2: exp = a & b;
                3'd3: exp = a | b;
                3'd4: exp = a ^ b;
                3'd5: exp = (a < b);
                3'd6: exp = {1'b0, a << b[2:0]};
                3'd7: exp = a >> b[2:0];
            endcase
            if ({carry, y} !== exp || zero !== (exp[7:0] == 0)) begin
                errors = errors + 1;
                $display("FAIL op=%0d a=%h b=%h got=%h exp=%h", op, a, b, {carry, y}, exp);
            end
        end
    endtask

    initial begin
        // edge cases
        for (i = 0; i < 8; i = i + 1) begin
            op = i;
            a = 8'h00; b = 8'h00; check;
            a = 8'hFF; b = 8'h01; check;
            a = 8'h00; b = 8'h01; check;
            a = 8'h80; b = 8'h80; check;
        end
        // random tests
        for (i = 0; i < 1000; i = i + 1) begin
            a = $random; b = $random; op = $random;
            check;
        end
        if (errors == 0) $display("ALL TESTS PASSED");
        else $display("%0d TESTS FAILED", errors);
        $finish;
    end
endmodule

