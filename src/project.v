/*
 * Copyright (c) 2026 Asad Ali
 * SPDX-License-Identifier: Apache-2.0
 */

`default_nettype none

module tt_um_asadkhan282_fp4_unit (
    input  wire [7:0] ui_in,    // Dedicated inputs
    output wire [7:0] uo_out,   // Dedicated outputs
    input  wire [7:0] uio_in,   // IOs: Input path
    output wire [7:0] uio_out,  // IOs: Output path
    output wire [7:0] uio_oe,   // IOs: Enable path (active high)
    input  wire        ena,      // enable pin
    input  wire        clk,      // clock
    input  wire        rst_n     // reset_n - active low
);

  // Unused bidirectional pins - drive to 0
  assign uio_out = 8'b0;
  assign uio_oe  = 8'b0;

  // Instantiate your FP4 top module here:
  // Map ui_in/uo_out to your fp4_top inputs and outputs
  fp4_top u_fp4_top (
      .clk   (clk),
      .rst_n (rst_n),
      .in_a  (ui_in[3:0]),
      .in_b  (ui_in[7:4]),
      .out   (uo_out[3:0])
  );

  // Drive unused top outputs to 0
  assign uo_out[7:4] = 4'b0;

endmodule
