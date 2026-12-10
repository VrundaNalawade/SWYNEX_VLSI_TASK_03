
module controller(
input reset,
input enable,
input input_a,
input input_b,
output output_y
);

assign output_y = (~reset) &
                  enable &
                  input_a &
                  input_b;
endmodule

