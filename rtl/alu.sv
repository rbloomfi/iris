`timescale 1ns/1ps

module alu # (
    parameter ADDR_WIDTH = 16
)
(
    input logic [ADDR_WIDTH-1:0] rs1,
    input logic [ADDR_WIDTH-1:0] rs2,

    // ADD, AND, RTL, NOT  (in order from 0-3)
    input logic [1:0] operation,

    output logic [ADDR_WIDTH-1:0] rd
);

always_comb begin

    case(operation)

        2'b00: rd = rs1 + rs2;
        2'b01: rd = rs1 & rs2;
        2'b10: rd = ((rs1 << rs2[3:0]) | (rs1 >> (ADDR_WIDTH - rs2[3:0])));
        2'b11: rd = ~rs1;
        default: rd = 16'hDEAD;

    endcase

end

endmodule