# Digital Controller Design — Verilog

## 1. Objective
Implement a small synthesizable digital controller using the supplied fictional practice data.

## 2. Files
- `practice-data.csv` — unchanged 16-record input dataset.
- `data-dictionary.csv` — field names and meanings.
- `digital_controller.v` — synthesizable Verilog design.
- `tb_digital_controller.v` — simulation testbench with three validation cases.
- `validation-template.csv` — completed validation record.
- `validation-notes.txt` — explanation of the validation evidence.

## 3. Logic and decisions
The supplied data has exactly one asserted expected output: T08. The Boolean expression matching all 16 supplied rows is:

    expected_output = (~reset) & enable & input_a & input_b

Assumptions:
- All normal input fields are 1-bit signals.
- `reset` is active-high and has priority by forcing the output low.
- The design is combinational; no clock or state storage is required.
- `X` in the testbench represents an unknown/missing value in simulation. It is not a valid binary input.
- The original CSV values and field names are preserved.

## 4. Original-to-output workflow
1. Read `practice-data.csv` and `data-dictionary.csv`.
2. Preserve the supplied CSV as the working input copy.
3. Derive the Boolean expression from the 16 rows.
4. Implement the expression in `digital_controller.v`.
5. Use `tb_digital_controller.v` to test a normal case, an unknown/missing input, and an invalid unknown reset.
6. Record expected and observed four-state logic results in `validation-template.csv`.

## 5. Validation
The three cases are:
- T01: `reset=0, enable=1, input_a=1, input_b=1` → output `1`.
- T02: `input_b=X` with other controls active → output `X`.
- T03: `reset=X` with other inputs active → output `X`.

The observed values in the CSV are manual evaluations of the Verilog four-state Boolean expression, not results from an HDL simulator run. Run the supplied testbench in an HDL simulator to obtain execution logs.

## 6. Reproduction
With Icarus Verilog installed, run:

    iverilog -g2012 -o controller_sim digital_controller.v tb_digital_controller.v
    vvp controller_sim

Expected console output:

    T01 Normal: expected=1 observed=1
    T02 Missing input: expected=x observed=x
    T03 Constraint violation: expected=x observed=x
    RESULT: ALL TESTS PASSED

## 7. Limitations
- This is a fictional educational example, not a real client or production controller.
- Unknown (`X`) behavior is for simulation and validation only; physical hardware inputs must be driven to valid 0 or 1 levels.
- The design has no clock, state machine, timing constraints, or physical implementation data.
- The testbench output shown above is the expected simulator output; it has not been captured from a simulator in this preparation environment.
