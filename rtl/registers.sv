`timescale 1ns/1ps

module registers # (
    parameter ADDR_WIDTH = 16,
    parameter ADDR_SIZE = $clog2(ADDR_WIDTH)
)
(

    input CLK,
    input WEN,

    input [ADDR_SIZE-1:0] rs1_a,
    input [ADDR_SIZE-1:0] rs2_a,
    input [ADDR_SIZE-1:0] rd_a,

    input [ADDR_WIDTH-1:0] rd,

    output logic [ADDR_WIDTH-1:0] rs1,
    output logic [ADDR_WIDTH-1:0] rs2

);

logic [ADDR_WIDTH-1:0] registers [0:ADDR_WIDTH-1];

always_ff @ (posedge CLK) begin

    if (WEN) registers[rd_a] <= rd;

    rs1 <= registers[rs1_a];
    rs2 <= registers[rs2_a];

end

endmodule