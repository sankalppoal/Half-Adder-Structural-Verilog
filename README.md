# Half Adder Using Structural Modeling

## 1. Objective

To design and simulate a Half Adder using structural
modeling in Verilog HDL with built-in gate primitives.

## 2. Design Description

A Half Adder is a combinational circuit that adds
two single-bit binary inputs and generates Sum
and Carry outputs.

Structural modeling describes a digital circuit
by connecting individual logic gates.

The design consists of two logic gates.

- XOR gate for Sum generation
- AND gate for Carry generation

## 3. Input and Output Signals

| Signal | Direction | Width | Description |
|--------|-----------|-------|-------------|
| A | Input | 1 bit | First operand |
| B | Input | 1 bit | Second operand |
| sum | Output | 1 bit | Addition result |
| carry | Output | 1 bit | Carry output |

## 4. Boolean Expressions

- Sum = A XOR B
- Carry = A AND B

## 5. Truth Table

| A | B | Sum | Carry |
|---|---|-----|-------|
| 0 | 0 | 0 | 0 |
| 0 | 1 | 1 | 0 |
| 1 | 0 | 1 | 0 |
| 1 | 1 | 0 | 1 |

## 6. RTL Design

```verilog
module has(A, B, sum, carry);

input A, B;
output sum, carry;

xor (sum, A, B);
and (carry, A, B);

endmodule
```

[View RTL Code](has.v)

## 7. Testbench

The testbench applies all four possible input
combinations to the Half Adder.

[View Testbench Code](hastb.v)

## 8. Verification Results

| Test Case | A | B | Sum | Carry | Status |
|-----------|---|---|-----|-------|--------|
| TC_01 | 0 | 0 | 0 | 0 | PASS |
| TC_02 | 0 | 1 | 1 | 0 | PASS |
| TC_03 | 1 | 0 | 1 | 0 | PASS |
| TC_04 | 1 | 1 | 0 | 1 | PASS |

All four input combinations were checked against
the expected truth table.

## 9. Modeling Style Comparison

| Dataflow Modeling | Structural Modeling |
|-------------------|---------------------|
| Uses assign statements | Uses gate primitives |
| Describes Boolean expressions | Describes gate connections |
| Uses operators such as ^ and & | Uses xor and and gates |

## 10. Key Learning Outcomes

- Structural modeling in Verilog
- Gate-level implementation
- Built-in gate primitives
- Combinational circuit design
- Testbench development
- Functional verification

## Author

Sankalp Poal

M.Tech – VLSI

COEP Technological University, Pune
