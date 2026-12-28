`timescale 1ns / 1ps

module tb_digital_controller;

reg reset;
reg enable;
reg input_a;
reg input_b;

wire output_y;

integer pass_count;
integer fail_count;

digital_controller DUT (
    .reset(reset),
    .enable(enable),
    .input_a(input_a),
    .input_b(input_b),
    .output_y(output_y)
);

task run_test;
    input integer test_id;
    input reg r;
    input reg en;
    input reg a;
    input reg b;
    input reg expected;

    begin
        reset = r;
        enable = en;
        input_a = a;
        input_b = b;

        #10;

        if (output_y === expected) begin
            $display("TEST %0d: PASS | Expected=%b Observed=%b",
                     test_id, expected, output_y);
            pass_count = pass_count + 1;
        end
        else begin
            $display("TEST %0d: FAIL | Expected=%b Observed=%b",
                     test_id, expected, output_y);
            fail_count = fail_count + 1;
        end
    end
endtask

initial begin

    pass_count = 0;
    fail_count = 0;

    $display("==================================");
    $display(" DIGITAL CONTROLLER TESTBENCH");
    $display("==================================");

    // All 16 supplied CSV test cases

    run_test(1,  0,0,0,0,0);
    run_test(2,  0,0,0,1,0);
    run_test(3,  0,0,1,0,0);
    run_test(4,  0,0,1,1,0);

    run_test(5,  0,1,0,0,0);
    run_test(6,  0,1,0,1,0);
    run_test(7,  0,1,1,0,0);
    run_test(8,  0,1,1,1,1);

    run_test(9,  1,0,0,0,0);
    run_test(10, 1,0,0,1,0);
    run_test(11, 1,0,1,0,0);
    run_test(12, 1,0,1,1,0);

    run_test(13, 1,1,0,0,0);
    run_test(14, 1,1,0,1,0);
    run_test(15, 1,1,1,0,0);
    run_test(16, 1,1,1,1,0);

    // Missing-input test: X represents unknown input_a

    run_test(17, 0,1,1'bx,1,1'bx);

    // Constraint violation: Z is not a valid binary input

    run_test(18, 0,1,1,1'bz,1'bx);

    $display("==================================");
    $display("TOTAL PASS = %0d", pass_count);
    $display("TOTAL FAIL = %0d", fail_count);
    $display("==================================");

    $finish;

end

endmodule
