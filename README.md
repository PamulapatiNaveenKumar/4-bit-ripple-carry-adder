# 4-bit-ripple-carry-adder
Design and simulation of a 4-bit Ripple Carry Adder using verilog
4-bit Ripple Carry Adder

Project Description

Design and simulation of a 4-bit Ripple Carry Adder using Verilog HDL.

Objectives

- Design a 1-bit Full Adder.
- Connect four Full Adders to form a 4-bit Ripple Carry Adder.
- Simulate all input combinations.
- Observe waveforms using EPWave.

Inputs

- A: 4-bit input
- B: 4-bit input
- Cin: Carry input

Outputs

- Sum: 4-bit output
- Cout: Carry output

Working Principle

A Ripple Carry Adder consists of four Full Adders connected in series. The carry output of each stage is connected to the carry input of the next stage.

Carry Propagation

The carry propagates from the Least Significant Bit (LSB) to the Most Significant Bit (MSB). Each stage waits for the previous carry to produce its output.

Tools Used

- Verilog HDL
- EDA Playground
- EPWave Simulator

Simulation

The Verilog design is tested using a testbench, and the output waveforms are observed in EPWave.
