`timescale 1ns/1ps

module tb_digital_controller;
    reg reset, enable, input_a, input_b;
    wire expected_output;
    integer errors;

    digital_controller dut (
        .reset(reset),
        .enable(enable),
        .input_a(input_a),
        .input_b(input_b),
        .expected_output(expected_output)
    );

    initial begin
        errors = 0;

        // Case 1: Normal valid input (matches supplied record T08).
        reset = 0; enable = 1; input_a = 1; input_b = 1;
        #10;
        $display("T01 Normal: expected=1 observed=%b", expected_output);
        if (expected_output !== 1'b1) errors = errors + 1;

        // Case 2: Missing input represented by X; other enables are active.
        reset = 0; enable = 1; input_a = 1; input_b = 1'bx;
        #10;
        $display("T02 Missing input: expected=x observed=%b", expected_output);
        if (expected_output !== 1'bx) errors = errors + 1;

        // Case 3: Constraint violation: reset is not a known binary value.
        reset = 1'bx; enable = 1; input_a = 1; input_b = 1;
        #10;
        $display("T03 Constraint violation: expected=x observed=%b", expected_output);
        if (expected_output !== 1'bx) errors = errors + 1;

        if (errors == 0)
            $display("RESULT: ALL TESTS PASSED");
        else
            $display("RESULT: %0d TEST(S) FAILED", errors);

        $finish;
    end
endmodule
