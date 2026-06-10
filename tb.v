`timescale 1ns / 1ps

module tb;
  parameter A_DW = 8;
  parameter B_DW = 8;
  parameter TYPE = 1;

  reg clk;
  reg iV;
  reg signed [A_DW-1:0] iA_I, iA_Q;
  reg signed [B_DW-1:0] iB_I, iB_Q;
    
  wire oV;
  wire signed [A_DW+B_DW:0] oC_I, oC_Q;

  initial clk = 0;
  always #5 clk = ~clk;

  complex_multiplier_dsp #(
    .A_DW(A_DW), 
    .B_DW(B_DW), 
    .TYPE(TYPE)
  ) u_dut (
    .iCLK(clk), 
    .iV(iV),
    .iA_I(iA_I), 
    .iA_Q(iA_Q),
    .iB_I(iB_I), 
    .iB_Q(iB_Q),
    
    .oV(oV), 
    .oC_I(oC_I), 
    .oC_Q(oC_Q)
  );
    
  initial begin
    iV = 0;
    iA_I = 0; iA_Q = 0;
    iB_I = 0; iB_Q = 0;
        
    #20;
    // 1 (3 + j4) * (1 + j2) = -5 + j10
    iA_I = 3;  iA_Q = 4;
    iB_I = 1;  iB_Q = 2;
    iV = 1;
    @(posedge clk); iV = 0;
        
    #50;
    // 2 (-2 - j3) * (5 - j1) = -13 - j13
    iA_I = -2; iA_Q = -3;
    iB_I = 5;  iB_Q = -1;
    iV = 1;
    @(posedge clk); iV = 0;

    #50;
    // 3 (-5 + j7) * (10 - j1) = -43 + j75
    iA_I = -5; iA_Q = 7;
    iB_I = 10;  iB_Q = -1;
    iV = 1;
    @(posedge clk); iV = 0;

    #50;
    // 4 (-3 - 3i) * (4 + 4i) = -j24
    iA_I = -3; iA_Q = -3;
    iB_I = 4;  iB_Q = 4;
    iV = 1;
    @(posedge clk); iV = 0;

    #50;
    // 5 (-2 - 3i) * (5 - 1i) = -10 + j10
    iA_I = -4; iA_Q = -2;
    iB_I = 1;  iB_Q = -3;
    iV = 1;
    @(posedge clk); iV = 0;

    #50;
    $stop;
  end

  always @(posedge clk) begin
    if (oV) begin
      $display("[%0t] Result: Re = %0d, Im = %0d", $time, oC_I, oC_Q);
    end
  end
endmodule
