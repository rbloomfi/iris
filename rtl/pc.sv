`timescale 1ns/1ps

module pc #(
    parameter ADDR_DEPTH = 11
)
(
    input CLK,
    input RST,

    input logic [ADDR_DEPTH-1:0]PC,
    input logic [ADDR_DEPTH-1:0]JUMP,

    input logic PC_SEL,

    output logic [ADDR_DEPTH-1:0] PC_NEXT
);

always_ff @ (posedge CLK) begin
    
    case(PC_SEL)

        1'b0: PC_NEXT <= PC + 2;
        1'b1: PC_NEXT <= JUMP;
        default: PC_NEXT <= 'h7ff;

    endcase
end

endmodule