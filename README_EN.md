<div align="center">

# 🌌 Gesture Particle Nebula

**Sculpt a 3D glowing particle nebula of 4,200 stars with real-time hand gestures in your browser**

[简体中文](./README.md) · [English](./README_EN.md)

[![Live Demo](https://img.shields.io/badge/Live%20Demo-GitHub%20Pages-4fc3ff?style=for-the-badge&logo=github)](https://ywx456.github.io/gesture-nebula-/)
[![Three.js](https://img.shields.io/badge/Three.js-0.160-7c6bff?style=for-the-badge&logo=threedotjs&logoColor=white)](https://threejs.org/)
[![MediaPipe](https://img.shields.io/badge/MediaPipe-Hands-00e5a0?style=for-the-badge&logo=google&logoColor=white)](https://developers.google.com/mediapipe)
[![License: MIT](https://img.shields.io/badge/License-MIT-ff5aa0?style=for-the-badge)](./LICENSE)

<br>

### 👉 [Launch Live Demo on GitHub Pages](https://ywx456.github.io/gesture-nebula-/)

Zero installation required — open the page, allow webcam access, and control the nebula with your hand.

<br>

![Gesture Particle Nebula Preview](./assets/preview.png)

</div>

---

## ✨ Highlights

- **Single-File, Zero-Build App**: The entire WebGL scene, bloom post-processing, particle physics simulation, and hand-tracking pipeline live in a single self-contained [`index.html`](./index.html).
- **Luminous 3D Nebula**: 4,200 HSL-varied particles rendered with Three.js `BufferGeometry`, `AdditiveBlending`, and `UnrealBloomPass` over deep-space exponential fog.
- **Responsive Hand Force Fields**: Powered by MediaPipe Hands (21 hand landmarks) with frame hysteresis debouncing and exponential smoothing for fluid vortex attraction and radial dispersion.
- **100% On-Device Privacy**: All webcam inference runs locally inside your browser — **no video frames or images are ever uploaded**.

---

## 🖐 Gesture Controls

Raise one hand in front of your webcam to shape the nebula in real time:

| Gesture | Action | Visual & Physical Effect |
| :--- | :--- | :--- |
| 🤏 **Pinch** | Bring thumb and index fingertips together | Creates a strong central attractor + tangential swirl around the fingertips, pulling particles into a glowing vortex |
| 🖐 **Open Palm** | Spread your fingers wide | Emits a radial repulsion field centered on your palm, pushing particles outward |
| ✋ **Hover / Neutral** | Move a relaxed hand near the nebula | Applies subtle local attraction and gentle swirling turbulence to nearby particles |

> 💡 **Tip**: Good lighting, a clean background, and keeping your hand roughly 40–80 cm from the camera yield the smoothest tracking.

---

## 🚀 Getting Started

### Option 1: Try Online (Recommended)

Visit the live GitHub Pages deployment (served over HTTPS for webcam permissions):

🔗 **https://ywx456.github.io/gesture-nebula-/**

1. Open the link and let the particle nebula load.
2. Click **开启摄像头** (*Enable Camera*) and grant camera permission.
3. Show your hand to the camera and try pinching and opening your palm.

---

### Option 2: Run Locally

> Browsers require a secure context (HTTPS or `http://localhost`) for webcam access. Do not open `index.html` directly via `file://`.

Clone the repository:

```bash
git clone https://github.com/ywx456/gesture-nebula-.git
cd gesture-nebula-
```

Start a local server with any of the following options:

- **Node.js (Recommended — zero dependencies, opens browser automatically)**:

  ```bash
  node scripts/serve.js
  ```

  Then visit `http://localhost:8000/` (custom port supported via `PORT=3000 node scripts/serve.js`).

- **Windows One-Click Launcher**:

  Double-click [`scripts/start.bat`](./scripts/start.bat) to start the server and open the app automatically.

- **Python Fallback** (if Node.js is not installed):

  ```bash
  python3 -m http.server 8000
  ```

  Then open `http://localhost:8000/` in your browser.

---

## 🧠 How It Works

| Component | Implementation |
| :--- | :--- |
| **3D Rendering & Bloom** | Three.js `0.160.0`, `BufferGeometry` point cloud, `EffectComposer` + `UnrealBloomPass`, `FogExp2` depth atmosphere |
| **Hand Tracking & Smoothing** | MediaPipe Hands `0.4` (21 landmarks), combined absolute distance & palm-normalized pinch ratio, hysteresis debouncing, and EMA smoothing |
| **Particle Dynamics** | Per-frame orbital drift, gentle center gravity, gesture-driven attractor/repeller/vortex fields, and velocity damping |
| **Hosting** | Pure static HTML with CDN dependencies, ready for GitHub Pages out of the box |

---

## 🔒 Privacy & Troubleshooting

- **Privacy**: Completely client-side with no backend or telemetry. Your webcam stream stays in browser memory for local MediaPipe inference and stops as soon as you close the tab.
- **Recommended Browsers**: Latest desktop **Chrome**, **Edge**, or **Safari** with WebGL and webcam support.
- **Camera won't start?**
  - Check the camera icon in your browser's address bar and ensure permission is allowed.
  - Make sure you opened the page via `https://` or `http://localhost` (not `file://` or plain LAN `http://`).
  - Verify no other application (Zoom, OBS, etc.) is holding exclusive access to your webcam.
- **Slow first load?**
  - Initial load fetches Three.js and MediaPipe Hands model assets from jsDelivr CDN; please allow a few seconds on slower connections.

---

## 📁 Project Structure

```text
gesture-nebula-/
├── index.html          # Main app (single-file Three.js + MediaPipe gesture nebula)
├── assets/
│   └── preview.png     # Live WebGL preview screenshot
├── scripts/
│   ├── serve.js        # Zero-dependency local static server (cross-platform)
│   └── start.bat       # Windows one-click launch script
├── README.md           # Chinese documentation
├── README_EN.md        # English documentation
└── LICENSE             # MIT License
```

---

## 📄 License

Released under the [MIT License](./LICENSE). Feel free to explore, fork, and remix.
