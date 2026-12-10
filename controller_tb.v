
`timescale 1ns/1ps

module controller_tb;

reg reset, enable, input_a, input_b;
wire output_y;
reg expected_output;

integer pass_count;
integer fail_count;

controller uut (
    .reset(reset),
    .enable(enable),
    .input_a(input_a),
    .input_b(input_b),
    .output_y(output_y)
);

task check;
input expected;
begin
    #10;
    expected_output = expected;
    if (output_y === expected_output) begin
        $display("PASS: Expected=%b Observed=%b",
                  expected_output, output_y);
        pass_count = pass_count + 1;
    end
    else begin
        $display("FAIL: Expected=%b Observed=%b",
                  expected_output, output_y);
        fail_count = fail_count + 1;
    end
end
endtask

initial begin
    $dumpfile("controller.vcd");
    $dumpvars(0, controller_tb);

    pass_count = 0;
    fail_count = 0;

    $display("Starting Controller Testbench");

    reset=0; enable=0; input_a=0; input_b=0; check(0);
    reset=0; enable=0; input_a=0; input_b=1; check(0);
    reset=0; enable=0; input_a=1; input_b=0; check(0);
    reset=0; enable=0; input_a=1; input_b=1; check(0);

    reset=0; enable=1; input_a=0; input_b=0; check(0);
    reset=0; enable=1; input_a=0; input_b=1; check(0);
    reset=0; enable=1; input_a=1; input_b=0; check(0);
    reset=0; enable=1; input_a=1; input_b=1; check(1);

    reset=1; enable=0; input_a=0; input_b=0; check(0);
    reset=1; enable=0; input_a=0; input_b=1; check(0);
    reset=1; enable=0; input_a=1; input_b=0; check(0);
    reset=1; enable=0; input_a=1; input_b=1; check(0);

    reset=1; enable=1; input_a=0; input_b=0; check(0);
    reset=1; enable=1; input_a=0; input_b=1; check(0);
    reset=1; enable=1; input_a=1; input_b=0; check(0);
    reset=1; enable=1; input_a=1; input_b=1; check(0);

    $display("-------------------------");
    $display("Total PASS = %0d", pass_count);
    $display("Total FAIL = %0d", fail_count);
    $finish;
end

endmodule

