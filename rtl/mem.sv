`timescale 1ns/1ps


// 2**11 = 2048 bytes x 2 byte RAM/ROM = 4kb
module mem #(
    parameter ADDR_DEPTH = 11,
    parameter ADDR_WIDTH = 16,
    parameter DATA_MEM_BASE = 11'h400 // Half for progrom, half for data, could be changed later
)
(
    input CLK,
    input WEN,

    input [ADDR_DEPTH-1:0] DATA_ADDR,
    input [ADDR_WIDTH-1:0] DATA_IN,
    output logic [ADDR_WIDTH-1:0] DATA_OUT,

    input [ADDR_DEPTH-1:0] INST_ADDR,
    output logic [ADDR_WIDTH-1:0] INST_OUT
);

logic [ADDR_WIDTH-1:0] ram [0:2**ADDR_DEPTH-1];

always_ff @ (posedge CLK) begin

    INST_OUT <= ram[INST_ADDR];

    if (WEN) ram[DATA_ADDR] <= DATA_IN;
    else DATA_OUT <= ram[DATA_ADDR];

end

endmodule