`timescale 1ns/1ps

/*

The goal of this project is to create a 16-bit computer with the lowest number of
instructions so that it's actually usable (looking at you, brainfuck)


Instructions:

add                  - 100 rs1 rs2  0 rd
set (lowest 9 bits)  - 000 imm[8:0]   rd
and                  - 101 rs1 rs2  0 rd
rotate (left)        - 110 rs2 rs2  0 rd
not                  - 111 rs1 0000 0 rd
load                 - 010 rs1 rs2  0 rd
store                - 011 rs1 rs2  00000
jmp (if equal)       - 001 rs1 rs2  imm[4:0]

*/

module iris # (
    parameter ADDR_WIDTH = 16,
    parameter ADDR_DEPTH = 11
)
(
    input clk,
    input rst_n
);

typedef struct packed {
    logic [ADDR_WIDTH-1:0] ir;
    logic [ADDR_DEPTH-1:0] pc;

    logic [ADDR_WIDTH-1:0] rs1;
    logic [ADDR_WIDTH-1:0] rs2;
    logic [ADDR_WIDTH-1:0] rd;

} pipeline_reg;

pipeline_reg fetch, decode, execute, memory, writeback;

// MODULES

pc PC(
    .CLK(clk),
    .RST(rst_n),

    .PC(decode.pc),
    .JUMP(),

    .PC_SEL(),
    .PC_NEXT(fetch.pc)
);

mem MEMORY(
    .CLK(clk),
    .WEN(),
    
    .DATA_ADDR(),
    .DATA_IN(),
    .DATA_OUT(),

    .INST_ADDR(decode.pc),
    .INST_OUT(decode.ir)
);

registers REGISTERS(
    .CLK(clk),
    .WEN(),

    .rs1_a(decode.ir[8:5]),
    .rs2_a(decode.ir[12:9]),
    .rd_a (writeback.ir[3:0]),

    .rd(writeback.rd),

    .rs1(decode.rs1),
    .rs2(decode.rs2)
);

alu ALU(
    .rs1(execute.rs1),
    .rs2(execute.rs2),

    .operation(),

    .rd()
);

// FETCH
always_ff @ (posedge clk) begin
    
end



endmodule