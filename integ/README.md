# Digital Integrator in Verilog

## 📌 Description

This project implements a simple digital integrator using Verilog HDL.

A digital integrator accumulates the input value at every rising edge of the clock.

The basic operation is:

Output(n) = Output(n-1) + Input(n)

## 📂 Project Structure

```text
verilog-integrator/
│
├── README.md
├── verilogcode/
│   └── integrator.v
│
└── testbench/
    └── integrator_tb.v