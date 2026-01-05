`timescale 1ns/1ps

module jcg #(
    parameter ADDR_WIDTH = 16
)
(

    input [ADDR_WIDTH-1:0] rs1,
    input [ADDR_WIDTH-1:0] rs2,

    output equal

);

assign equal = (rs1 == rs2);

endmodule