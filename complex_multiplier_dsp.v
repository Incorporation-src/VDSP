module complex_multiplier_dsp #(
  parameter A_DW = 16,
  parameter B_DW = 16,
  parameter TYPE = 1
) (
  input wire                   iCLK,
  input wire                   iV,
  input wire signed [A_DW-1:0] iA_I,
  input wire signed [A_DW-1:0] iA_Q,
  input wire signed [B_DW-1:0] iB_I,
  input wire signed [B_DW-1:0] iB_Q,
  
  output reg                      oV,
  output reg signed [A_DW+B_DW:0] oC_I,
  output reg signed [A_DW+B_DW:0] oC_Q
);
  reg v1, v2, v3;

  reg signed [A_DW-1:0] r_a_i, r_a_q;
  reg signed [B_DW-1:0] r_b_i, r_b_q;

  reg signed [A_DW:0] pre_add_0, pre_add_2;
  reg signed [B_DW:0] pre_add_1;

  reg signed [A_DW+B_DW-1:0] m0, m1, m2, m3;

  reg signed [A_DW+B_DW:0] res_i, res_q;

  always @(posedge iCLK) begin
    v1 <= iV;
    v2 <= v1;
    v3 <= v2;
    oV <= v3;

    r_a_i <= iA_I;
    r_a_q <= iA_Q;
    r_b_i <= iB_I;
    
r_b_q<= iB_Q;

    if (TYPE == 2) begin
      pre_add_0 <= $signed(iA_I) + $signed(iA_Q);
      pre_add_1 <= $signed(iB_I) + $signed(iB_Q);
      pre_add_2 <= $signed(iA_Q) - $signed(iA_I);
    end

    if (TYPE == 1) begin
      m0 <= $signed(r_a_i) * $signed(r_b_i);
      m1 <= $signed(r_a_q) * $signed(r_b_q);
      m2 <= $signed(r_a_i) * $signed(r_b_q);
      m3 <= $signed(r_a_q) * $signed(r_b_i);
    end else begin
      m0 <= $signed(r_b_q) * $signed(pre_add_0);
      m1 <= $signed(r_a_i) * $signed(pre_add_1);
      m2 <= $signed(r_b_i) * $signed(pre_add_2);
    end

    if (TYPE == 1) begin
      res_i <= $signed(m0) - $signed(m1);
      res_q <= $signed(m2) + $signed(m3);
    end else begin
      res_i <= $signed(m1) - $signed(m0);
      res_q <= $signed(m1) + $signed(m2);
    end

    oC_I <= res_i;
    oC_Q <= res_q;
  end
endmodule
