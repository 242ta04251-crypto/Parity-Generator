`timescale 1ns/1ps

module parity_generator #(
    parameter DATA_WIDTH = 8
)(
    input  wire [DATA_WIDTH-1:0] data_in,
    output wire                  even_parity,
    output wire                  odd_parity
);

    // Even parity:
    // XOR reduction is 1 when data contains an odd number of 1s.
    // Therefore, parity bit is XOR of all data bits.
    assign even_parity = ^data_in;

    // Odd parity is the complement of even parity.
    assign odd_parity = ~^data_in;

endmodule
