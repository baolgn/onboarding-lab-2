module Exercise3 (
    input clk,
    input nReset,
    input [3:0] a,
    input [15:0] b,
    input [15:0] c,
    output [15:0] out
);

  wire [7:0] alpha_d;
  wire [7:0] beta_d;

  // alpha: mystery1 instance for lower bits
  Mystery1 alpha (
      .a(a[1:0]),
      .b(b[7:0]),
      .c(c[7:0]),
      .d(alpha_d)
  );

  // beta: mystery1 instance for upper bits
  Mystery1 beta (
      .a(a[3:2]),
      .b(b[15:8]),
      .c(c[15:8]),
      .d(beta_d)
  );

  // gamma: mystery2 sequential module
  Mystery2 gamma (
      .clk(clk),
      .nReset(nReset),
      .a_in(alpha_d),
      .b_in(beta_d),
      .out(out)
  );

endmodule
