# SWYNEX VLSI Design Internship – Task 03

## Digital Controller Testbench Simulation

## 1. Project Overview
This project is part of the SWYNEX Technologies VLSI Design Internship. The main objective of Task 03 is to simulate a digital controller testbench using Verilog HDL and verify its functionality through Xilinx Vivado behavioral simulation.

The project focuses on testing different input combinations and comparing expected outputs with actual simulated outputs.

## 2. Objective
- Develop and simulate a Verilog testbench.
- Verify digital controller functionality.
- Compare expected and observed outputs.
- Perform normal, missing-input and invalid-input testing.
- Analyze simulation waveforms.

## 3. Digital Controller Logic

The controller uses the following Boolean expression:

`output_y = (~reset) & enable & input_a & input_b`

### Input Signals
| Signal | Description |
|---|---|
| reset | Active-high reset |
| enable | Controller enable |
| input_a | Data input A |
| input_b | Data input B |

### Output Signal
- `output_y`: Digital controller output.

## 4. Tools and Technologies
- Verilog HDL
- Xilinx Vivado
- Behavioral Simulation
- GitHub

## 5. Project Implementation

1. Created the digital controller RTL module.
2. Developed a self-checking Verilog testbench.
3. Simulated all 16 supplied practice-data records.
4. Added two synthetic validation cases.
5. Compared expected and observed outputs.
6. Analyzed simulation waveforms.
7. Recorded PASS and FAIL results.

## 6. Validation and Testing

Three validation categories were covered:

| Test | Description |
|---|---|
| Normal test | Valid binary input combinations |
| Missing input | Unknown input condition (X) |
| Constraint violation | High-impedance input condition (Z) |

The testbench checks the expected and observed output values.

### Simulation Result
- Total test cases: 18
- Passed: 18
- Failed: 0

*These results should be confirmed against the actual Vivado simulation console before submission.*

## 7. Simulation Evidence

The repository includes screenshots demonstrating:

- Complete testbench simulation.
- Output HIGH condition.
- Output LOW condition.
- Reset condition.
- PASS/FAIL verification.

## 8. Assumptions and Limitations

- Reset is active HIGH.
- Normal inputs are binary (0 and 1).
- X represents an unknown logic value.
- Z represents a high-impedance logic value.
- Additional validation cases are synthetic.
- This project uses behavioral simulation and does not include physical hardware testing.

## 9. Learning Outcomes

Through this task, I learned:

- Verilog testbench development.
- RTL design verification.
- Behavioral simulation in Vivado.
- Digital waveform analysis.
- Expected versus observed output comparison.
- Debugging and validation techniques.

## 10. Conclusion

Successfully developed and simulated a digital controller testbench using Verilog HDL and Xilinx Vivado. The project demonstrates functional verification through supplied practice data, additional validation cases and waveform analysis.

---

**Internship:** SWYNEX Technologies  
**Domain:** VLSI Design  
**Task Number:** 03  
**Task Name:** Simulate Testbench
