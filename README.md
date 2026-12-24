<div align="center">

# 🌌 手势粒子星云 · Gesture Particle Nebula

**用双手在浏览器中实时操控 4,200 颗 3D 发光粒子星云**

[简体中文](./README.md) · [English](./README_EN.md)

[![Live Demo](https://img.shields.io/badge/Live%20Demo-GitHub%20Pages-4fc3ff?style=for-the-badge&logo=github)](https://ywx456.github.io/gesture-nebula-/)
[![Three.js](https://img.shields.io/badge/Three.js-0.160-7c6bff?style=for-the-badge&logo=threedotjs&logoColor=white)](https://threejs.org/)
[![MediaPipe](https://img.shields.io/badge/MediaPipe-Hands-00e5a0?style=for-the-badge&logo=google&logoColor=white)](https://developers.google.com/mediapipe)
[![License: MIT](https://img.shields.io/badge/License-MIT-ff5aa0?style=for-the-badge)](./LICENSE)

<br>

### 👉 [点击立即在线体验（GitHub Pages）](https://ywx456.github.io/gesture-nebula-/)

无需安装任何软件，打开浏览器、允许摄像头权限，伸出手即可实时互动。

<br>

![手势粒子星云渲染预览](./assets/preview.png)

</div>

---

## ✨ 项目亮点

- **零构建单文件架构**：完整的 3D 渲染管线、Bloom 后处理辉光、粒子物理场与手部识别逻辑全部集成在单个 [`index.html`](./index.html) 中，开箱即用。
- **深空发光粒子星云**：由 4,200 颗带 HSL 色彩微扰的粒子构成，结合 Three.js 加法混合（`AdditiveBlending`）与 `UnrealBloomPass` 呈现细腻的霓虹星云辉光。
- **实时手势物理力场**：基于 MediaPipe Hands 捕捉 21 个手部关键点，经帧计数防抖与指数平滑映射到 3D 空间控制点，带来跟手顺滑的吸聚、漩涡与推散体验。
- **100% 本地推理，隐私安全**：摄像头画面与手部姿态识别完全在你的浏览器本地完成，**不向任何服务器上传视频或图像数据**。

---

## 🖐 手势交互指南

将一只手放入摄像头画面中，星云会跟随你的手部位置与姿态实时响应：

| 手势 | 动作方式 | 视觉与物理效果 |
| :--- | :--- | :--- |
| 🤏 **捏合指尖** | 拇指与食指指尖靠拢 | 以指尖中点为控制中心，在周围形成强引力场与切向旋转力，将星云吸入指尖漩涡 |
| 🖐 **张开手掌** | 舒展手指并张开手掌 | 以掌心为中心向外释放径向推力，将周围粒子群迅速推散 |
| ✋ **手部靠近** | 保持自然/中性手势移动 | 靠近粒子群时产生柔和的局部牵引与轻微漩涡扰动 |

> 💡 **小贴士**：保持手部光线充足、背景简洁，并距离摄像头约 40–80 cm，识别效果最稳定流畅。

---

## 🚀 快速开始

### 方式一：直接在线体验（推荐）

直接打开托管在 GitHub Pages 的在线页面（自带 HTTPS，满足浏览器摄像头安全策略）：

🔗 **https://ywx456.github.io/gesture-nebula-/**

1. 打开页面，等待星云加载完成。
2. 点击 **「开启摄像头」**，在浏览器弹窗中选择 **允许**。
3. 将手伸入镜头，尝试捏合指尖与张开手掌。

---

### 方式二：本地运行

> 浏览器调用摄像头要求安全上下文（HTTPS 或 `http://localhost`），请勿直接双击 `index.html` 通过 `file://` 协议打开。

克隆仓库到本地：

```bash
git clone https://github.com/ywx456/gesture-nebula-.git
cd gesture-nebula-
```

选择以下任意一种方式启动本地服务：

- **Node.js（推荐，零依赖且自动打开浏览器）**：

  ```bash
  node scripts/serve.js
  ```

  启动后访问 `http://localhost:8000/`（可通过 `PORT=3000 node scripts/serve.js` 自定义端口）。

- **Windows 一键启动**：

  双击运行 [`scripts/start.bat`](./scripts/start.bat)，脚本会自动启动本地服务并打开浏览器。

- **Python 备用方式**（未安装 Node.js 时）：

  ```bash
  python3 -m http.server 8000
  ```

  随后在浏览器打开 `http://localhost:8000/`。

---

## 🧠 技术实现

| 模块 | 实现方案 |
| :--- | :--- |
| **3D 渲染与后处理** | Three.js `0.160.0`、`BufferGeometry` 粒子系统、`EffectComposer` + `UnrealBloomPass` 辉光、指数深空雾（`FogExp2`） |
| **手势识别与防抖** | MediaPipe Hands `0.4`（21 点手部关键点）、结合指尖绝对距离与相对手掌比例判定捏合、帧数滞后防抖 + 指数平滑插值（EMA） |
| **粒子力学模型** | 每帧叠加星云自转角速度、中心微弱回落引力、手势局部引力/斥力/切向旋涡场以及速度阻尼 |
| **部署方式** | 纯静态页面，CDN 加载依赖，通过 GitHub Pages 开箱即用 |

---

## 🔒 隐私说明与常见问题

- **隐私保护**：本项目为纯前端静态页面，不含后端服务或数据上报。摄像头视频流仅在浏览器内存中用于 MediaPipe 本地推理，关闭页面即立即释放摄像头。
- **推荐浏览器**：桌面端最新版 **Chrome**、**Edge** 或 **Safari**（需开启 WebGL 与摄像头权限）。
- **摄像头无法开启？**
  - 检查浏览器地址栏左侧的权限图标，确认已允许当前站点访问摄像头。
  - 确保通过 `https://` 或 `http://localhost` 访问，而不是 `file://` 或局域网明文 `http://`。
  - 确认摄像头未被微信、Zoom、OBS 等其他程序独占。
- **首次加载稍慢？**
  - 首次打开需从 jsDelivr CDN 加载 Three.js 与 MediaPipe Hands 模型文件，网络环境较慢时请耐心等待几秒。

---

## 📁 项目结构

```text
gesture-nebula-/
├── index.html          # 主应用（单文件 Three.js + MediaPipe 手势粒子星云）
├── assets/
│   └── preview.png     # 粒子星云渲染预览图
├── scripts/
│   ├── serve.js        # 无依赖本地静态服务器（支持跨平台自动打开浏览器）
│   └── start.bat       # Windows 一键启动脚本
├── README.md           # 中文说明文档
├── README_EN.md        # English documentation
└── LICENSE             # MIT 开源协议
```

---

## 📄 开源协议

本项目基于 [MIT License](./LICENSE) 开源，欢迎自由体验、学习与二次创作。
