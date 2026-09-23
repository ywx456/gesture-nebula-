# 手势粒子星云

单文件网页应用：使用 Three.js + MediaPipe，通过摄像头实时识别手部姿态，用手势操控 3D 发光粒子星云。

## 功能

- 🤏 捏合指尖：粒子向指尖吸聚并形成漩涡
- 🖐 张开手掌：将粒子向外推开
- ✋ 手部靠近：轻微扰动粒子
- 🌌 粒子发光带辉光效果，深色背景
- 🎥 自带摄像头权限提示

## 本地运行

摄像头需要浏览器安全上下文，请通过本地服务访问，不要直接用 `file://` 打开。

方式一：双击 `outputs/start-website.bat`（Windows），会自动启动服务并打开浏览器。

方式二：命令行运行：

```powershell
node outputs/serve.js
```

然后访问 <http://localhost:8000/outputs/gesture-particle-nebula.html>。

## GitHub Pages

1. 将仓库推送到 GitHub。
2. 在仓库 `Settings → Pages` 中，将 Source 设为 `Deploy from a branch`，Branch 选择 `main`、目录选择 `/ (root)`。
3. 根目录的 `index.html` 会自动跳转到应用页面。

## 文件结构

- `outputs/gesture-particle-nebula.html`：主应用（单 HTML 文件）
- `outputs/serve.js`：无依赖的本地静态服务器
- `outputs/start-website.bat`：Windows 一键启动脚本
