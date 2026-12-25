
# 🌊 Underwater Sonar Target Detection

<p align="center">
  <b>MATLAB-Based Active Underwater Sonar Simulation</b>
  <br>
  Digital Signal Processing | Nirma University
</p>

<p align="center">
  <img src="images/active_sonar_concept.webp" width="750" alt="Active Sonar System Block Diagram">
</p>

---

## 📌 Overview

**Underwater Sonar Target Detection** is a MATLAB-based simulation project that demonstrates how Digital Signal Processing (DSP) techniques can be used to detect and estimate the range of underwater targets using active sonar.

The system generates a Linear Frequency Modulated (LFM) chirp signal, simulates delayed and attenuated echoes reflected from underwater targets, and adds noise to represent underwater conditions.

The received signal is processed using digital filtering, matched filtering, FFT analysis, envelope detection, and Constant False Alarm Rate (CFAR) detection to identify target echoes and estimate their distances.

This project focuses on understanding the complete active sonar detection process through MATLAB simulation.

## 🎯 Project Objectives

- Understand the working principle of active underwater sonar.
- Generate an LFM chirp signal using MATLAB.
- Model underwater target echoes with propagation delay and attenuation.
- Simulate noise in the received signal.
- Apply bandpass filtering to reduce unwanted noise.
- Implement matched filtering for echo detection.
- Perform FFT and spectrogram analysis.
- Implement CFAR-based target detection.
- Estimate target distance using echo time delay.
- Analyze the effect of SNR and bandwidth on detection performance.

---

## 🔄 System Block Diagram

The sonar system consists of three main sections: Transmit Side, Receive Side, and Digital Signal Processing.

<p align="center">
  <img src="images/active_sonar_concept.webp" width="850" alt="Sonar System Block Diagram">
  <br>
  <em>Figure 1: Block Diagram of an Active Sonar System</em>
</p>

### 1. Transmit Side

- **Signal Generator:** Generates the required sonar chirp signal.
- **Power Amplifier:** Increases the strength of the generated signal.
- **Transmitting Transducer:** Converts the electrical signal into an acoustic sound wave.
- **Water Channel + Target:** Represents underwater propagation and reflection from the target.

### 2. Receive Side

- **Receiving Transducer (Hydrophone):** Receives the reflected echo.
- **Amplifier:** Increases the strength of the received signal.
- **Filter:** Reduces unwanted noise.
- **ADC:** Converts the analog signal into digital samples.

### 3. Processing Side

- Digital filtering.
- Matched filtering.
- FFT analysis.
- Envelope detection.
- CFAR target detection.
- Target range estimation.

---

## ⚙️ Proposed System Flowchart

The following flowchart represents the complete processing sequence used in the proposed sonar detection system.

<p align="center">
  <img src="images/system_flowchart.webp" width="650" alt="Proposed Sonar System Flowchart">
  <br>
  <em>Figure 2: Proposed System Flowchart</em>
</p>

### Processing Steps

1. Start the simulation.
2. Generate the sonar chirp pulse.
3. Amplify and transmit the signal.
4. Generate delayed and attenuated target echoes.
5. Add noise to the received signal.
6. Apply digital filtering.
7. Perform matched filtering.
8. Analyze frequency characteristics using FFT.
9. Apply CFAR for target detection.
10. Estimate target range using echo delay.
11. Display the detection results.

---

## 📊 MATLAB Simulation Results

The MATLAB simulation demonstrates the detection of multiple randomly generated underwater targets.

<p align="center">
  <img src="images/reported_matlab_output.webp" width="850" alt="MATLAB Sonar Simulation Results">
  <br>
  <em>Figure 3: MATLAB Simulation Output (Reproduced from Project Report)</em>
</p>

The report shows three detected target echoes with example simulated target ranges:

| Target | Simulated Range |
|---|---:|
| Target 1 | 309.7242 m |
| Target 2 | 476.6632 m |
| Target 3 | 674.3614 m |

**Observations:**

- The received signal contains noise.
- Bandpass filtering reduces unwanted frequency components.
- Matched filtering produces sharp peaks corresponding to target echoes.
- CFAR identifies target peaks using an adaptive threshold.
- The detected echo delays are converted into estimated target ranges.

*Note: The displayed results are reproduced from the supplied project report. They are not a newly generated simulation run. Target ranges and amplitudes are randomized in the MATLAB code, so results may vary between executions.*

---

## 🔬 Simulation Parameters

| Parameter | Value |
|---|---:|
| Sampling Frequency (fs) | 200 kHz |
| Chirp Centre Frequency (f0) | 25 kHz |
| Chirp Bandwidth (B) | 10 kHz |
| Pulse Duration (T) | 2 ms |
| Speed of Sound (c) | 1500 m/s |
| Input SNR | 0 dB |
| Number of Targets | 3 |
| CFAR Reference Cells | 20 per side |
| CFAR Guard Cells | 4 per side |
| False Alarm Probability | 0.001 |

---

## 📐 Mathematical Model

### 1. LFM Chirp Signal

The transmitted chirp signal is represented as:

\[
s(t)=A\cos(2\pi f_0t+\pi kt^2)
\]

Where:

- A = Signal amplitude
- f0 = Starting frequency
- k = Chirp rate
- t = Time

Chirp rate:

\[
k=\frac{B}{T}
\]

### 2. Received Echo Signal

The received signal is modeled as:

\[
r(t)=\alpha s(t-\tau)+n(t)
\]

Where:

- α = Attenuation factor
- τ = Round-trip time delay
- n(t) = Added noise

### 3. Target Range Estimation

For a monostatic sonar system:

\[
R=\frac{c\tau}{2}
\]

Where:

- R = Target range in metres
- c = Speed of sound in water
- τ = Measured round-trip delay

### 4. CFAR Detection

The CFAR threshold is calculated using:

\[
Threshold=\alpha_{CFAR}\times
(\text{Average of Reference Cells})
\]

If the Cell Under Test (CUT) exceeds the calculated threshold, a target is declared.

### 5. Range Resolution

The approximate theoretical range resolution is:

\[
\Delta R=\frac{c}{2B}
\]

For the selected parameters:

\[
\Delta R=\frac{1500}{2\times10000}
\]

\[
\boxed{\Delta R=0.075\ m}
\]

The theoretical range resolution is approximately 7.5 cm under ideal conditions.

---

## 🧠 DSP Techniques Used

| Technique | Purpose |
|---|---|
| LFM Chirp Generation | Generate the transmitted sonar pulse |
| Noise Addition | Simulate underwater noise |
| Bandpass Filtering | Remove unwanted frequency components |
| Matched Filtering | Enhance the reflected target echo |
| FFT | Analyze frequency characteristics |
| Envelope Detection | Extract the signal magnitude |
| Spectrogram | Analyze frequency variations over time |
| CFAR | Detect targets using an adaptive threshold |
| Range Estimation | Calculate target distance using echo delay |

---

## 📈 Performance Analysis

The project report evaluates detection probability at different input SNR values while maintaining a CFAR false alarm probability of 0.001.

| Input SNR (dB) | Detection Probability (Pd) |
|---:|---:|
| -10 | 0.21 |
| -5 | 0.58 |
| 0 | 0.93 |
| 5 | 0.99 |
| 10 | 1.00 |

**Key Findings:**

- Increasing SNR improves target detection probability.
- Matched filtering provides processing gain.
- Higher bandwidth improves theoretical range resolution.
- CFAR adapts the detection threshold according to local noise levels.

---

## 🛠️ Technologies Used

- **MATLAB** – Simulation and signal processing.
- **Signal Processing Toolbox** – Filtering and signal analysis.
- **Digital Signal Processing** – Matched filtering, FFT, and detection.
- **LFM Chirp Signal** – Sonar waveform generation.
- **CFAR Algorithm** – Adaptive target detection.

### MATLAB Functions Used

- `designfilt()`
- `filtfilt()`
- `filter()`
- `hilbert()`
- `fft()`
- `plot()`

---

## 🚀 How to Run the Project

### Requirements

- MATLAB installed on your system.
- MATLAB Signal Processing Toolbox.

### Execution

1. Clone this repository:

   ```bash
   git clone https://github.com/YOUR_USERNAME/underwater-sonar-target-detection.git
   ```

2. Open MATLAB.

3. Navigate to the project directory.

4. Open the `simulation` folder.

5. Open the MATLAB script:

   ```text
   underwater_sonar_target_detection.m
   ```

6. Run the script.

7. Observe the target detection output and estimated ranges.

---

## 📁 Repository Structure

```text
underwater-sonar-target-detection/
│
├── README.md
│
├── docs/
│   └── Underwater Sonar Target Detection.pdf
│
├── images/
│   ├── active_sonar_concept.webp
│   ├── system_flowchart.webp
│   └── reported_matlab_output.webp
│
└── simulation/
    ├── README.md
    └── underwater_sonar_target_detection.m
```

---

## 📄 Project Documentation

The complete academic project report is available below.

📘 **[Download / View Underwater Sonar Target Detection Project Report (PDF)](docs/Underwater%20Sonar%20Target%20Detection.pdf)**

The report covers:

- Introduction to underwater sonar.
- Underwater acoustics fundamentals.
- Sonar system block diagram.
- Sonar equation.
- Signal modelling and echo generation.
- Digital signal processing techniques.
- CFAR target detection.
- MATLAB simulation and code.
- Results and performance analysis.
- Applications, limitations, and future scope.

---

## 🌍 Applications

The principles demonstrated in this project are relevant to:

- Naval defence and underwater surveillance.
- Submarine and ship detection.
- Underwater mine detection.
- Autonomous Underwater Vehicles (AUVs).
- Remotely Operated Vehicles (ROVs).
- Ocean floor mapping.
- Underwater search and rescue.
- Marine biology and fish tracking.

---

## ⚠️ Limitations

- The simulation uses a simplified underwater propagation model.
- Noise and reverberation may affect detection accuracy.
- Multipath propagation is not fully modelled.
- Target motion and Doppler effects are not implemented in the simulation.
- Results are MATLAB simulation outputs, not measurements from physical sonar hardware.

---

## 🔮 Future Scope

The project can be extended with:

- Machine-learning-based underwater target classification.
- Multiple hydrophone array processing.
- Direction-of-arrival estimation.
- Doppler processing for moving targets.
- Realistic underwater channel modelling.
- Real-time implementation using FPGA or embedded DSP hardware.

---

## 🎓 Academic Information

| Details | Information |
|---|---|
| Project Title | Underwater Sonar Target Detection |
| Project Type | Special Assignment |
| Student Name | Krishna Patel |
| Roll Number | 25BEC519 |
| Subject | Digital Signal Processing |
| Project Guide | Dr. Rutul Patel |
| Department | Electronics and Communication Engineering |
| Institute | Institute of Technology, Nirma University |
| Location | Ahmedabad, Gujarat |
| Year | 2026 |

---

## 📚 References

1. A. V. Oppenheim, A. S. Willsky, and S. H. Nawab, *Signals and Systems*, 2nd Edition, Prentice Hall, 1996.
2. MathWorks – Matched Filtering, MATLAB and Simulink Documentation.
3. MathWorks – Constant False Alarm Rate (CFAR) Detection Documentation.
4. Wikipedia – Sonar.
5. GeeksforGeeks – Digital Signal Processing Basics.

---

<p align="center">
  <b>Underwater Sonar Target Detection</b>
  <br>
  Digital Signal Processing Project
  <br><br>
  Developed by <b>Krishna Patel</b>
  <br>
  Institute of Technology, Nirma University
</p>
