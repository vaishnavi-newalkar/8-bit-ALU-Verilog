# 8-bit Arithmetic Logic Unit (ALU) in Verilog

This project implements an **8-bit Arithmetic Logic Unit (ALU)** using **Verilog Hardware Description Language (HDL)**.
The ALU performs multiple arithmetic and logical operations based on a **4-bit select signal** and produces a **16-bit output result**.

The design also includes a **Verilog testbench** to simulate and verify the functionality of all ALU operations.

---

## 📌 Features

The ALU supports the following operations:

| Select Signal (`sel`) | Operation      | Description |    |
| --------------------- | -------------- | ----------- | -- |
| 0000                  | Addition       | `A + B`     |    |
| 0001                  | Subtraction    | `A - B`     |    |
| 0010                  | Bitwise AND    | `A & B`     |    |
| 0011                  | Bitwise OR     | `A          | B` |
| 0100                  | Bitwise XOR    | `A ^ B`     |    |
| 0101                  | Multiplication | `A * B`     |    |
| 0110                  | Left Shift     | `A << 1`    |    |
| 0111                  | Right Shift    | `A >> 1`    |    |

The output is **16 bits** wide to support multiplication results.

---

## 🧠 Design Overview

### ALU Module

The ALU module takes two **8-bit operands** and performs an operation depending on the **select signal (`sel`)**.

**Inputs**

* `A [7:0]` → First operand
* `B [7:0]` → Second operand
* `sel [3:0]` → Operation selector

**Output**

* `result [15:0]` → Result of selected ALU operation

The implementation uses a **combinational `case` statement** to select the required operation.

---

### Testbench

The **testbench (`alu_tb.v`)** is used to verify the ALU functionality.

Test inputs used in simulation:

```
A = 10
B = 5
```

The testbench sequentially applies different `sel` values to test all supported operations.

---

## 📂 Project Structure

```
8-bit-ALU-Verilog
│
├── alu_8bit.v      # Verilog implementation of the 8-bit ALU
├── alu_tb.v        # Testbench for simulation
└── README.md       # Project documentation
```

---

## ⚙️ Simulation

The design can be simulated using common HDL tools such as:

* ModelSim
* Icarus Verilog
* GTKWave
* Vivado Simulator

### Example using Icarus Verilog

Compile the design:

```
iverilog alu_8bit.v alu_tb.v
```

Run simulation:

```
vvp a.out
```

---

## 📊 Example Results

For inputs:

```
A = 10
B = 5
```

| Operation      | Result |
| -------------- | ------ |
| Addition       | 15     |
| Subtraction    | 5      |
| AND            | 0      |
| OR             | 15     |
| XOR            | 15     |
| Multiplication | 50     |
| Left Shift     | 20     |
| Right Shift    | 5      |

---

## 🛠 Skills Demonstrated

* Verilog HDL
* Digital Logic Design
* Arithmetic Logic Unit Architecture
* Testbench Development
* Hardware Simulation

---

## 🚀 Possible Improvements

Future extensions for this design could include:

* Overflow and carry flag support
* Parameterized ALU bit width
* Additional ALU operations
* Waveform analysis using GTKWave or ModelSim
* Integration into a simple processor datapath
