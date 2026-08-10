# Even/Odd Parity Generator in Verilog

## Description

This project implements an Even/Odd Parity Generator using Verilog HDL.

A parity bit is used for simple error detection during data transmission.

The design generates:

- Even parity bit
- Odd parity bit

The default data width is 8 bits, but it can be changed using the `DATA_WIDTH` parameter.

## Files

```text
parity-generator/
├── src/
│   └── parity_generator.v
├── tb/
│   └── parity_generator_tb.v
└── README.md
