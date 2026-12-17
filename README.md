# DoB Sequence Detector (FSM)

Moore FSM in Verilog that detects the date 30 July in a serial bitstream.

Pattern: `0111_11110` (4-bit month, 5-bit day)
States: 10 (S0 to S9)
Overlapping detection: supported
Reset: asynchronous, active high

## Run

iverilog -g2012 -o sim dob_detector.v tb_dob_detector.v
vvp sim
