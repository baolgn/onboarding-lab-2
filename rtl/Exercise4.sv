/**
  @brief An asynchronous mux/decoder

  @input sel   input select
  @input cs    chip select

  @input alpha alpha input
  @input beta  beta input
  @input gamma gamma input

  @output out output
*/
module Exercise4 (
    input [1:0] sel,
    input cs,

    input [7:0] alpha,
    input [7:0] beta,
    input [7:0] gamma,

    output logic [7:0] out
);

  always_comb begin
    if (!cs)
      out = 8'd0;
    else
      case (sel)
        2'd0:    out = alpha;
        2'd1:    out = beta;
        2'd2:    out = gamma;
        default: out = 8'd0;
      endcase
  end

endmodule
