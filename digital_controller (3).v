// Digital Controller - synthesizable combinational logic
// Inputs are 1-bit fictional practice values.
module digital_controller (
    input  wire reset,
    input  wire enable,
    input  wire input_a,
    input  wire input_b,
    output wire expected_output
);

    // Active-high reset; output is asserted only when all conditions are met.
    assign expected_output = (~reset) & enable & input_a & input_b;

endmodule
