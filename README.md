# Log Distance Path Loss Model

A modular MATLAB implementation of the **Log-Distance Path Loss Model** with **Log-Normal Shadowing**, simulating received power and path loss versus distance for a **WiFi (IEEE 802.11n)** system at 2.4 GHz and 5 GHz. The model extends the Friis free space equation to account for random shadowing effects caused by obstacles such as hills, trees, and buildings.

---

## Repository Structure

```
├── src/
│   ├── FriisModel.m               # Friis free space function (reused for reference path loss at d0)
│   ├── LogDistanceModel.m         # Log-distance + log-normal shadowing function
│   └── Log_Distance_Main.m        # Main script — parameters, calls functions, plots
├── Results/
│   ├── Pr_vs_Distance_2_4GHz.png
│   ├── Pr_vs_Distance_5GHz.png
│   └── PathLoss_vs_Distance_2_4GHz_vs_5GHz.png
└── README.md
```

---

## Background

The **Friis model** is accurate only under ideal line-of-sight conditions with no obstructions. In real-world environments, the received signal deviates randomly from the free-space prediction due to **shadowing** — signal blockage caused by buildings, terrain, and vegetation.

The **Log-Distance Path Loss Model** extends Friis by:

1. Using a configurable **path loss exponent n** to model different environments (not fixed at 2 like Friis)
2. Adding a **log-normal random variable** to model the random shadowing fluctuations around the mean path loss

This makes it suitable for a much wider range of environments including urban, suburban, and indoor scenarios.

---

## Model Equation

$$[P_L(d)]_{dB} = [P_L(d_0)]_{dB} + 10n\log_{10}\left(\frac{d}{d_0}\right) + \chi \qquad d_f \leq d_0 \leq d$$

| Symbol | Description |
|---|---|
| $P_L(d)$ | Path loss at distance d (dB) |
| $P_L(d_0)$ | Reference path loss at d0 — computed using Friis equation |
| $n$ | Path loss exponent (environment dependent) |
| $d_0$ | Reference distance (m) |
| $\chi$ | Log-normal shadowing term: $\chi \sim \mathcal{N}(0,\ \sigma^2)$ |
| $\sigma$ | Shadowing standard deviation (dB) |

The received power is then given by:

$$P_r\ (dBm) = P_t + G_t + G_r - PL(d) - 10\log_{10}(L)$$

---

## Path Loss vs Received Power

These two outputs answer different questions:

| | Path Loss | Received Power |
|---|---|---|
| What it measures | Channel absorption | Power arriving at receiver |
| Depends on Pt | No | Yes |
| Depends on antennas | No | Yes |
| Unit | dB | dBm |
| Trend with distance | Increases | Decreases |
| Useful for | Characterizing the channel | Checking link feasibility vs sensitivity |

---

## Shadowing Effect

| Sigma | Meaning | Curve behavior |
|---|---|---|
| $\sigma = 0$ dB | No shadowing | Smooth deterministic envelope (mean path loss only) |
| $\sigma = 2$ dB | Light shadowing | Random fluctuations around the smooth envelope |

Note: $\sigma = 0$ is **not** the same as Friis. It uses the same log-distance formula but with $n = 2.5$ instead of the free-space $n = 2$. The $\sigma = 0$ curve represents the mean received power that the shadowing curve fluctuates around.

---

## System Parameters (Task 3 — WiFi IEEE 802.11n)

| Parameter | Value |
|---|---|
| Frequency | 2.4 GHz and 5 GHz |
| Transmitted Power | 1 mW (0 dBm) |
| Tx Antenna Gain | 3 dBi |
| Rx Antenna Gain | 0 dBi (isotropic) |
| System Losses L | 1.6 |
| Reference Distance d0 | 1 m |
| Path Loss Exponent n | 2.5 |
| Shadowing sigma | 2 dB and 0 dB |
| Distance Range | 1 – 10,000 m |

---

## Code Structure

The simulation is split into three files for modularity and reusability:

### FriisModel.m
Shared utility function originally built in Lab 1. Reused here to compute the **reference path loss at d0** in free space conditions, avoiding code duplication.

```matlab
[Pr_dBm, PL_dB] = FriisModel(Pt_dBm, Gt_dBi, Gr_dBi, f, d0, L, n)
```

### LogDistanceModel.m
Implements the log-distance path loss model with log-normal shadowing. Internally calls `FriisModel.m` to get the reference path loss at d0. Contains no plotting or parameter definitions — pure computation only.

```matlab
[PL_dB, Pr_dBm] = LogDistanceModel(Pt_dBm, Gt_dBi, Gr_dBi, L, f, d0, d, n, sigma)
```

### Log_Distance_Main.m
Main entry point. Defines all system parameters, calls `LogDistanceModel` for all four combinations (2 frequencies × 2 sigma values), and produces three separate figures.

---

## Getting Started

### Requirements
- MATLAB R2018b or later
- No additional toolboxes required
- `FriisModel.m` must be in the same `src/` folder

### Running the Simulation

1. Clone the repository:
```bash
git clone https://github.com/your-username/Log-Distance-Path-Loss-Model.git
cd Log-Distance-Path-Loss-Model
```

2. Open MATLAB and navigate to `src/`:
```matlab
cd src
```

3. Run the main script:
```matlab
Log_Distance_Main
```

Three figures will appear automatically.

---

## Results

| File | Description |
|---|---|
| `Pr_vs_Distance_2_4GHz.png` | Received power vs distance at 2.4 GHz — shadowing vs no shadowing |
| `Pr_vs_Distance_5GHz.png` | Received power vs distance at 5 GHz — shadowing vs no shadowing |
| `PathLoss_vs_Distance_2_4GHz_vs_5GHz.png` | Path loss vs distance comparing both frequencies and both shadowing cases |

Key observations:
- The **shadowing curve** ($\sigma = 2$ dB) fluctuates randomly around the smooth envelope due to the log-normal random component.
- The **smooth envelope** ($\sigma = 0$ dB) represents the mean path loss — the deterministic backbone of the model.
- **5 GHz** suffers higher path loss than 2.4 GHz at every distance due to its shorter wavelength and higher reference path loss at d0.
- Beyond a few hundred meters both frequencies show the characteristic slope controlled by the path loss exponent n = 2.5, which is steeper than free space (n = 2).

---

## Path Loss Exponent Reference

| Environment | Typical n |
|---|---|
| Free space | 2.0 |
| Urban area (LOS) | 2.7 – 3.5 |
| Obstructed indoor | 3.0 – 5.0 |
| Suburban | 3.0 – 3.5 |
| This simulation | 2.5 |

---

## License

This project is released for academic and educational use. Feel free to use, modify, and share with attribution.
