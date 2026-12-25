# Underwater Sonar Target Detection

A MATLAB-based simulation of active underwater sonar target detection using an LFM chirp, delayed and attenuated echoes, additive noise, bandpass filtering, matched filtering, envelope detection, and CFAR thresholding. The detected echo delays are converted into estimated target ranges.

## Repository contents

```text
underwater-sonar-target-detection/
├── README.md
├── docs/
│   ├── original-project-report.pdf
│   └── complete-project-documentation.docx
├── images/
│   ├── active_sonar_concept.png
│   ├── system_block_diagram.png
│   ├── system_flowchart.png
└── simulation/
    ├── README.md
    ├── underwater_sonar_target_detection.m
    └── reported_matlab_output.png
```

## Simulation parameters in the report

| Parameter | Report value |
|---|---:|
| Sampling frequency | 200 kHz |
| Chirp centre frequency | 25 kHz |
| Chirp bandwidth | 10 kHz |
| Pulse duration | 2 ms |
| Assumed sound speed | 1500 m/s |
| Input SNR | 0 dB |
| CFAR reference cells | 20 per side |
| CFAR guard cells | 4 per side |
| False-alarm probability | 0.001 |

**Target-count clarification:** The simulation code in the report sets `numTargets = 3` and randomly generates three ranges between 50 m and 700 m. The simulation output figure shows three prominent peaks. The parameter table separately lists 300 m as a nominal target range; the code and output therefore represent the three-target random simulation rather than a fixed single 300 m target.

## How to run

1. Open `simulation/underwater_sonar_target_detection.m` in MATLAB.
2. Run the script.
3. The script prints the randomly generated actual target ranges and the estimated detected ranges, then plots the matched-filter envelope against range.

The script uses MATLAB Signal Processing Toolbox functions `designfilt`, `filtfilt`, and `hilbert`. Since target ranges and amplitudes are randomized, a new run will not necessarily reproduce the exact values printed in the report. The image in `simulation/reported_matlab_output.png` is the output figure included in the report, not a claim of a fresh execution.

## Scope and source accuracy

The supplied report documents a MATLAB simulation. It contains a system block diagram, a process flowchart, MATLAB code screenshots, and a MATLAB output figure. It does **not** document a physical circuit implementation or hardware prototype. Accordingly, this repository contains no `circuit/` or `hardware/` folders and makes no claim of hardware testing.

The editable MATLAB file is a careful text transcription of the code screenshots in Chapter 10 of the report. Refer to `docs/original-project-report.pdf` for the source document and `docs/complete-project-documentation.docx` for the expanded project documentation.

## Academic details

- Prepared by: Krishna Patel
- Roll No.: 25BEC519
- Subject: Digital Signal Processing
- Guided by: Dr. Rutul Patel
- Department: Electronics and Communication Engineering, Institute of Technology, Nirma University
- Report date: September 2026
