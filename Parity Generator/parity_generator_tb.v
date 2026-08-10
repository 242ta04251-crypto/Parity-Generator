`timescale 1ns/1ps

module parity_generator_tb;

    parameter DATA_WIDTH = 8;

    reg  [DATA_WIDTH-1:0] data_in;
    wire                  even_parity;
    wire                  odd_parity;

    // Instantiate the DUT (Design Under Test)
    parity_generator #(
        .DATA_WIDTH(DATA_WIDTH)
    ) dut (
        .data_in(data_in),
        .even_parity(even_parity),
        .odd_parity(odd_parity)
    );

    initial begin

        $display("========================================");
        $display("       EVEN / ODD PARITY GENERATOR");
        $display("========================================");
        $display(" Data       Even Parity    Odd Parity");
        $display("----------------------------------------");

        data_in = 8'b00000000;
        #10;
        $display(" %b       %b             %b",
                 data_in, even_parity, odd_parity);

        data_in = 8'b00000001;
        #10;
        $display(" %b       %b             %b",
                 data_in, even_parity, odd_parity);

        data_in = 8'b00000011;
        #10;
        $display(" %b       %b             %b",
                 data_in, even_parity, odd_parity);

        data_in = 8'b10101010;
        #10;
        $display(" %b       %b             %b",
                 data_in, even_parity, odd_parity);

        data_in = 8'b11111111;
        #10;
        $display(" %b       %b             %b",
                 data_in, even_parity, odd_parity);

        data_in = 8'b10000001;
        #10;
        $display(" %b       %b             %b",
                 data_in, even_parity, odd_parity);

        $display("----------------------------------------");
        $display("Simulation completed successfully.");
        $finish;
    end

endmodule
