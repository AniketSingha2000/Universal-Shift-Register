# Universal Shift Register (USR)

## Overview

This project implements a **Universal Shift Register (USR)** in **Verilog HDL**, supporting multiple data transfer modes including:

* **SISO** – Serial In Serial Out
* **SIPO** – Serial In Parallel Out
* **PISO** – Parallel In Serial Out
* **PIPO** – Parallel In Parallel Out

The design is verified using a **Verilog testbench** and waveform simulation.

---

## Features

* Supports **4-bit shift register operation**
* Multiple shifting modes using **mode selection**
* Serial and parallel data transfer
* Synchronous operation using clock signal
* Reset functionality included
* Verified through simulation and waveform analysis

---

## Mode Selection

| Mode | Operation                       |
| ---- | ------------------------------- |
| `00` | SISO (Serial In Serial Out)     |
| `01` | SIPO (Serial In Parallel Out)   |
| `10` | PISO (Parallel In Serial Out)   |
| `11` | PIPO (Parallel In Parallel Out) |

---

## Inputs and Outputs

### Inputs

* `clk` : Clock signal
* `rst` : Reset signal
* `s_in` : Serial input
* `load` : Parallel load enable
* `shift` : Shift enable
* `p_in[3:0]` : Parallel input
* `mode[1:0]` : Mode selection

### Outputs

* `s_out` : Serial output
* `p_out[3:0]` : Parallel output

---

## Simulation

The functionality of the Universal Shift Register is verified using a **testbench** with waveform generation (`.vcd`) for analyzing shifting operations and output behavior.

---

## Files

* `design.v` → Universal Shift Register RTL design
* `testbench.v` → Testbench for functional verification

---

## Tools Used

* **Verilog HDL**
* **ChipVerify IDE**
* **Waveform Viewer (VCD)**

---

## Author

**Aniket Singha**
