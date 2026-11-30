# AHEAD — Acoustic Hyper-Localization Engine & Alert Detection

![Status](https://img.shields.io/badge/Status-Completed%20Prototype-brightgreen)
![DSP](https://img.shields.io/badge/DSP-MATLAB%20%7C%20FFT%20%7C%20TDOA-0076A8?logo=mathworks&logoColor=white)
![IoT](https://img.shields.io/badge/IoT-Node--RED%20%7C%20MQTT%20%7C%20ntfy-8F0000?logo=nodered&logoColor=white)
![Domain](https://img.shields.io/badge/Domain-Signals%20%26%20Systems%20%7C%20Emergency%20Dispatch-6F42C1)

> Edge-to-cloud acoustic threat detection and TDOA hyper-localization pipeline that processes 3-second audio windows in MATLAB, dispatches JSON telemetry through Node-RED and MQTT, renders a tactical map, and pushes Priority-5 mobile alerts via `ntfy`.

![AHEAD Architecture Block Diagram](Block_Diagram.jpg)

## Project Overview & Scope
Emergency dispatch often loses critical response time due to panicked human reporting, high ambient urban noise, and imprecise incident locations[cite: 24, 25]. Developed as a Signals and Systems project at Anurag University, **AHEAD** pairs local time- and frequency-domain signal processing with automated IoT orchestration to detect threat signatures, estimate epicenter coordinates, and alert responders with minimal latency[cite: 24, 26, 51, 52].

- **Completed:** 4-sensor tower grid simulation (`src/ahead_simulation_engine.mlx`) across three threat profiles (**Ballistic Fire** `~5000 Hz`, **Structural Collapse** `~150 Hz`, **Gas Rupture** `~1200 Hz`), cross-correlation and statistical validation (`src/proof.m`), and a Node-RED orchestration pipeline (`src/nodered_flow.json`) feeding a tactical map and `ntfy` mobile push alerts[cite: 28, 30, 31, 32, 33, 40, 41, 42, 85].
- **Validated Pipeline Stages:** Verified cross-correlation delay peak detection, 3σ statistical gating (`99.7%` normal noise coverage / `< 0.273%` tail probability), hyperbolic TDOA coordinate estimation (`[X: 1452.1m, Y: 3890.4m]` in simulation and tactical map intercept at `LAT: 17.40102 | LON: 78.49603`), and Priority-5 mobile lock-screen notifications[cite: 29, 31, 32, 33, 34, 35].
- **Purpose:** Bridges discrete-time Signals & Systems theory (sampling, cross-correlation, FFT/spectrograms, and TDOA geometry) with real-time emergency telemetry and dispatch workflows[cite: 24, 26, 29, 51, 57].

## System Architecture & Workflow

    [ 4-Mic Sensor Grid (fs = 44.1 kHz, v = 343 m/s) ]
                          │
                          ▼
         [ MATLAB DSP Engine (src/ahead_simulation_engine.mlx & src/proof.m) ]
         - 3s buffer & 3σ dynamic noise thresholding
         - Cross-correlation (xcorr) delay & FFT / spectrogram analysis
         - Hyperbolic TDOA epicenter estimation & JSON payload
                          │
                          ▼  (HTTP POST -> http://127.0.0.1:1880/ahead-alert)
         [ Node-RED Orchestration (src/nodered_flow.json) ]
                          │
         ┌────────────────┼────────────────┐
         ▼                ▼                ▼
    [ Audit CSV ]    [ MQTT Publish ]   [ ntfy REST API ]
    (Black Box)      (HiveMQ / Local)   (Priority-5 Push)
                          │                │
                          ▼                ▼
                    [ Tactical Map ]  [ Mobile Alert ]

## Experimental Results & Validation

### 1. Signal Extraction & Cross-Correlation
Using MATLAB's `xcorr` on shifted microphone waveforms isolates the arrival lag peak ($\Delta t$) between sensor channels, providing the differential time delay needed for acoustic triangulation[cite: 30, 31].

![Shifted Acoustic Signals and Cross-Correlation Peak](Cross_Correlation.jpg)

### 2. Dynamic 3σ Thresholding & TDOA Localization
Tracking rolling mean and standard deviation establishes dynamic `±3σ` detection bounds to suppress routine background fluctuations before solving TDOA hyperbolic intersections across the sensor array[cite: 26, 32, 33].

![TDOA Hyperbolic Localization Plot](TDOA_Localization.jpg)

### 3. Node-RED Orchestration, Tactical Map & Mobile Alert
Incoming JSON payloads trigger audit logging, MQTT publishing, dark-mode tactical map visualization, and Priority-5 lock-screen notifications via `ntfy`[cite: 29, 34, 35, 45, 47, 48].

![Node-RED Flow Canvas](NodeRED_Flow.jpg)

![Tactical Map and Telemetry Intercept Dashboard](Tactical_Map.jpg)

![Mobile ntfy Topic and Lock-Screen Alert](Mobile_Alert.jpg)

## Setup & Usage

1. **Start Node-RED & Import Flow:**
   - Start Node-RED (`node-red`) and open `http://127.0.0.1:1880/`[cite: 30, 66].
   - Import `src/nodered_flow.json` via **Menu → Import**, configure your MQTT broker if needed, and click **Deploy**[cite: 47, 49, 85].
2. **Run the MATLAB DSP Engine:**
   - Open `src/ahead_simulation_engine.mlx` (and `src/proof.m`) in MATLAB[cite: 85].
   - Select `SCENARIO` (`1` = Ballistic Fire, `2` = Structural Collapse, `3` = Gas Rupture) and run to generate the waveform/spectrogram figure and send the JSON payload to Node-RED[cite: 40, 42, 43, 50].
3. **Subscribe to Mobile Alerts (`ntfy`):**
   - Subscribe to your `ntfy` topic in the `ntfy` mobile app to receive Priority-5 push alerts[cite: 29, 30, 35].

## Limitations & Future Scope
- **Current Scope:** Uses synthetic 3-second acoustic waveforms, randomized grid coordinates, and simplified TDOA estimation without physical microphone hardware, clock-drift modeling, or multipath/reverberation compensation[cite: 29, 40, 42, 50].
- **Future Work:** Integrate physical acoustic sensors and edge hardware, train ML/DL classifiers on real-world urban/industrial datasets, and add automated drone dispatch hooks[cite: 36].

## Repository Structure

    AHEAD-Acoustic-Hyper-Localization/
    ├── src/
    │   ├── ahead_simulation_engine.mlx  # MATLAB live script for TDOA simulation, FFT/spectrogram & HTTP uplink
    │   ├── nodered_flow.json            # Node-RED flow (HTTP POST -> CSV, MQTT, ntfy)
    │   └── proof.m                      # MATLAB signal/statistical validation script
    ├── Block_Diagram.jpg                # Edge-to-cloud block diagram
    ├── Cross_Correlation.jpg            # Shifted waveforms & cross-correlation peak plot
    ├── TDOA_Localization.jpg            # TDOA hyperbolic intersection plot
    ├── NodeRED_Flow.jpg                 # Node-RED flow capture
    ├── Tactical_Map.jpg                 # Tactical map & telemetry intercept capture
    ├── Mobile_Alert.jpg                 # Mobile ntfy notification capture
    └── README.md                        # Architecture, workflow, results & setup guide

> Complete course presentation deck and documentation are available upon request.

## Contributors
- **Gottumukkala Sri Vaishnavi** ([@Sri-Vaishnavi-G](https://github.com/Sri-Vaishnavi-G)) — DSP modeling, TDOA/telemetry pipeline & documentation[cite: 52]
- **Varikuppala Srividya** ([@Srividya1089](https://github.com/Srividya1089)) — DSP modeling, Node-RED/alert integration & documentation[cite: 52]
