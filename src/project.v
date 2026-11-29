/*
 * Copyright (c) 2026 Gergo Erdi
 * SPDX-License-Identifier: Apache-2.0
 */

`default_nettype none

module tt_um_gergoerdi_morse(
  input  wire [7:0] ui_in,    // Dedicated inputs
  output wire [7:0] uo_out,   // Dedicated outputs
  input  wire [7:0] uio_in,   // IOs: Input path
  output wire [7:0] uio_out,  // IOs: Output path
  output wire [7:0] uio_oe,   // IOs: Enable path (active high: 0=input, 1=output)
  input  wire       ena,      // always 1 when the design is powered, so you can ignore it
  input  wire       clk,      // clock
  input  wire       rst_n     // reset_n - low to reset
);

  // Unused outputs assigned to 0.
   assign uio_out = 0;
   assign uio_oe  = 0;
   
   // Suppress unused signals warning
   wire _unused_ok = &{ena, ui_in, uio_in};

   wire morse;
   
   topEntity u_topEntity(
                         .CLK_100MHZ(clk),
                         .RESET(~rst_n),
                         .RX(ui_in[3]),
                         .MORSE(morse));
   
   assign uo_out[6:0] = {7{morse}};
   assign uo_out[7] = 0;
  
endmodule
