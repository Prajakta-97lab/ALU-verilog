`timescale 1ns/1ps
// Self-checking: all 16 x 16 x 8 = 2048 input combinations
module ALU_tb;
    reg  [3:0] A, B;
    reg  [2:0] opcode;
    wire [7:0] result;
    reg  [7:0] exp;
    reg  [3:0] low;
    integer a, b, op, errors;

    ALU uut (.A(A), .B(B), .opcode(opcode), .result(result));

    initial begin
        errors = 0;
        for (op = 0; op < 8; op = op + 1)
        for (a = 0; a < 16; a = a + 1)
        for (b = 0; b < 16; b = b + 1) begin
            A = a; B = b; opcode = op; #1;
            case (op)
                0: exp = a + b;
                1: begin low = a - b; exp = low; end          // wraps if B > A
                2: exp = a * b;
                3: exp = (b != 0) ? ((a % b) * 16 + a / b)    // {remainder, quotient}
                                  : (a * 16);                 // divide by zero
                4: exp = a * 2;
                5: exp = a / 2;
                6: begin low = ~(a & b); exp = low; end
                7: begin low = ~(a | b); exp = low; end
            endcase
            if (result !== exp) begin
                errors = errors + 1;
                $display("FAIL op=%0d A=%0d B=%0d got=%0d exp=%0d", op, a, b, result, exp);
            end
        end
        if (errors == 0) $display("TEST PASSED: 2048 cases");
        else             $display("TEST FAILED: %0d errors", errors);
        $finish;
    end
endmodule
