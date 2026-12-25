# 🌊 Underwater Sonar Target Detection

**MATLAB-Based Active Sonar Simulation | Digital Signal Processing**

## Overview

A MATLAB-based simulation of an active underwater sonar system for detecting targets and estimating their range using reflected acoustic signals.

The system generates LFM chirp pulses, models delayed target echoes, introduces noise, and applies digital signal processing techniques to identify underwater targets.

## Key Features

- LFM Chirp Signal Generation
- Underwater Echo and Noise Modelling
- Digital Bandpass Filtering
- Matched Filter Detection
- FFT and Frequency Analysis
- Envelope Detection
- CFAR-Based Target Detection
- Target Range Estimation

## Simulation Parameters

| Parameter | Value |
|---|---:|
| Sampling Frequency | 200 kHz |
| Centre Frequency | 25 kHz |
| Chirp Bandwidth | 10 kHz |
| Pulse Duration | 2 ms |
| Sound Velocity | 1500 m/s |
| Input SNR | 0 dB |
| CFAR False Alarm Probability | 0.001 |

## Mathematical Model

**Target Range Estimation:**

\[
R=\frac{c\times\Delta t}{2}
\]

**Theoretical Range Resolution:**

\[
\Delta R=\frac{c}{2B}=0.075\text{ m}
\]

The theoretical range resolution is approximately **7.5 cm** under ideal conditions.

## Technologies Used

- MATLAB
- Signal Processing Toolbox
- Digital Signal Processing
- LFM Chirp
- Matched Filtering
- FFT
- CFAR Detection

## Getting Started

**Requirements:** MATLAB and Signal Processing Toolbox.

```bash
git clone https://github.com/KrishnaPatel1509/Underwater-Sonar-Target-Detection.git
```

1. Open MATLAB.
2. Navigate to the `simulation` directory.
3. Open `underwater_sonar_target_detection.m`.
4. Run the script to observe the simulation results.

## Applications

- Underwater Surveillance
- Submarine Detection
- Underwater Object Detection
- Autonomous Underwater Vehicles (AUVs)
- Ocean Floor Mapping
- Underwater Search and Rescue

## Limitations

- Simplified underwater propagation model.
- Multipath propagation is not fully modelled.
- Doppler effects and target motion are not implemented.
- MATLAB simulation only; no physical sonar hardware.

## Future Scope

- Machine-learning-based target classification.
- Multiple hydrophone array processing.
- Doppler analysis.
- Realistic underwater channel modelling.
- FPGA-based real-time implementation.

## Academic Information

| Detail | Information |
|---|---|
| Student | Krishna Patel |
| Roll Number | 25BEC519 |
| Subject | Digital Signal Processing |
| Guide | Dr. Rutul Patel |
| Department | Electronics & Communication Engineering |
| Institute | Nirma University |
| Year | 2026 |

---

**Developed by Krishna Patel**  
*Institute of Technology, Nirma University*
