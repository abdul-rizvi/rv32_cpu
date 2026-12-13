`timescale 1ns/1ps

module tb_smoke;
    reg [31:0] imem [0:63];
    integer i;

    initial begin
        for (i = 0; i < 64; i = i + 1)
            imem[i] = 32'h00000013; // NOP

        $readmemh("build/smoke.hex", imem);

        $display("Instruction 0: 0x%08h (expected 0x00a00093)", imem[0]);
        $display("Instruction 1: 0x%08h (expected 0x01400113)", imem[1]);
        $display("Instruction 2: 0x%08h (expected 0x002081b3)", imem[2]);
        $display("Instruction 3: 0x%08h (expected 0x00000063)", imem[3]);
        $finish;
    end
endmodule
