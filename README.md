# 📦 Synchronous FIFO Using Verilog HDL

## Overview
This project presents the design and verification of a **parameterized Synchronous FIFO (First-In First-Out) buffer** implemented using **Verilog HDL**.  
The FIFO operates in a **single clock domain**, ensuring that both read and write operations are synchronized to the same clock edge.

In addition to basic FIFO functionality, the design includes **almost-full** and **almost-empty** status indicators, which provide early warning signals for flow control in practical digital systems. The correctness of the design is validated using a **self-checking testbench**, eliminating the need for manual waveform inspection.

This project focuses on strengthening core concepts such as **sequential logic**, **buffer design**, **pointer-based memory management**, and **RTL-level verification**, which are essential in **digital system design and VLSI frontend development**.

---

## Project Objectives
- Design a **synchronous FIFO** using Verilog HDL  
- Support parameterized **data width** and **FIFO depth**  
- Implement **almost-full** and **almost-empty** early warning flags  
- Ensure correct **First-In First-Out data ordering**  
- Prevent overflow and underflow using status flags  
- Verify functionality using a **self-checking testbench**  
- Validate behavior through **ModelSim simulation**

---

## System Specifications

| Feature | Description |
|------|------------|
| FIFO Type | Synchronous FIFO |
| Clock Domains | Single |
| Data Width | Parameterized |
| FIFO Depth | Parameterized |
| Memory Type | Register-based |
| Flow Control | Full, Empty, Almost Full, Almost Empty |
| Reset | Active-high |
| Clock Edge | Rising edge |
| Design Style | Synchronous RTL |

---

## FIFO Interface

### Inputs
- `clk` : System clock  
- `rst` : Active-high reset  
- `wr_en` : Write enable signal  
- `rd_en` : Read enable signal  
- `din` : Data input bus  

### Outputs
- `dout` : Data output bus  
- `full` : Indicates FIFO is full  
- `empty` : Indicates FIFO is empty  
- `almost_full` : Early warning before FIFO becomes full  
- `almost_empty` : Early warning before FIFO becomes empty  

---

## FIFO Operation

The FIFO stores incoming data in the order it is received and outputs data in the same order, following the **First-In First-Out** principle.

### Write Operation
- Data is written into the FIFO on the **rising edge of the clock**
- A write occurs only when `wr_en` is high and the FIFO is not full
- After a successful write, the write pointer advances to the next location

### Read Operation
- Data is read from the FIFO on the **rising edge of the clock**
- A read occurs only when `rd_en` is high and the FIFO is not empty
- After a successful read, the read pointer advances to the next location

Both pointers operate in a **circular manner**, allowing efficient reuse of memory locations.

---

## Flow Control Logic

To manage FIFO occupancy safely, the design uses a **count-based mechanism**:

- `full` is asserted when the FIFO reaches its maximum depth  
- `empty` is asserted when no data is stored  
- `almost_full` is asserted when the FIFO occupancy crosses a predefined upper threshold  
- `almost_empty` is asserted when the FIFO occupancy falls below a predefined lower threshold  

These early warning signals are commonly used in real systems to prevent overflow and underflow when immediate stopping or starting is not possible.

---

## Design Architecture

The FIFO is implemented using the following key blocks:

1. **Memory Array**
   - Stores FIFO data entries
   - Indexed using read and write pointers

2. **Write Pointer**
   - Points to the next location where incoming data will be stored
   - Advances on valid write operations

3. **Read Pointer**
   - Points to the next location from which data will be read
   - Advances on valid read operations

4. **Occupancy Counter**
   - Tracks the number of stored elements
   - Used to generate full, empty, almost-full, and almost-empty flags

This modular structure improves readability, maintainability, and debugging clarity.
<img width="1536" height="1024" alt="fifo_architecture" src="https://github.com/user-attachments/assets/f83a35ad-1cd1-4f21-a413-a257bbf2e328" />

---

## Verification and Simulation

The FIFO is verified using a **self-checking testbench** written for simulation.

Verification methodology:
- Random data is written into the FIFO
- A reference model stores the expected data sequence
- During read operations, FIFO output data is automatically compared with the reference model
- Any mismatch results in immediate simulation failure

Simulation was performed using **ModelSim**, and waveform analysis confirms:
- Correct read and write sequencing
- Proper assertion and de-assertion of status flags
- Correct FIFO data ordering
- Stable and predictable behavior across reset and normal operation

---

## Tools and Technologies
- **Verilog HDL**
- **SystemVerilog (for testbench)**
- **ModelSim (Intel FPGA Starter Edition)**
- RTL Design and Functional Verification

---

## Author
**Avinash Tanti**
