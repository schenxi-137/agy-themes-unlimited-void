<p align="center">
  <img src="assets/logo.png" width="112" alt="AGY Themes · Unlimited Void Logo" />
</p>

<h1 align="center">AGY Themes · Unlimited Void（无量空处）</h1>

<p align="center">
  <strong>专为 Google Antigravity 打造的五条悟 G 笔水墨主题插件</strong><br/>
  <em>A bespoke sumi-ink &amp; Six-Eyes cyan theme plugin for Google Antigravity — with dual-mode 24fps animated &amp; 2K master artwork editions.</em>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Antigravity-Theme%20Plugin-2cd9ff?style=flat-square" alt="Antigravity Theme Plugin" />
  <img src="https://img.shields.io/badge/Version-2.1.0-0f141d?style=flat-square" alt="Version 2.1.0" />
  <img src="https://img.shields.io/badge/License-MIT-48eab8?style=flat-square" alt="MIT License" />
  <img src="https://img.shields.io/badge/Zero%20API%20Key-开箱即用-6eeeff?style=flat-square" alt="No API Key Needed" />
</p>

---

## 插件简介与核心亮点

把五条悟的 **G 笔水墨破晓**、**暗房六眼觉醒** 与 **深空冰蓝代码美学** 完整装进你的 Google Antigravity 工作台。本插件为纯主题架构（**无后台常驻进程、无需任何 API Key、零启动额外拖慢**），并在一个插件内同时提供两套可一键自由切换的方案：

- **双模式自由切换**：
  - **方案 A · `24fps 动态版`**：每次打开主页或新建对话（New chat），客户端原生播放完整 4 幕启动演出（`1152×648`、81 帧 `24fps`、暗房零马赛克、抗抽搐飘发、播完永久定格），零外部程序。
  - **方案 B · `2K 原画版` + 无损片头**：主页采用未裁剪的 `2000×1125` 印刷级原画静帧（`PSNR 45.8 dB`），在 2K/4K 屏上每一根 G 笔发丝都清晰锐利；Windows 用户还可选用内置的 **GPU 硬解无边框启动器**，启动客户端时先全屏播放 `1440×810 25fps H.264 CRF 14` 无损片头，播完无缝淡入 2K 主页。
- **全界面深度定制**：
  - **主页（Home）**：精准贴合 Antigravity 垂直渐隐遮罩，与 `#07090d` 墨底自然融合；
  - **对话区（Chat）**：低干扰水墨氛围底纹 + 自适配拉伸安全 SVG 阅读栏边饰（任意窗口宽度不拉伸变形）；
  - **代码高亮（Syntax）**：以六眼青蓝 `#2cd9ff` 为视觉锚点，兼顾翠青字符串、冰蓝常量与琥珀正则，满足 WCAG AA 阅读对比度。

---

## 效果展示

> **替换提示**：下方已自动关联仓库内的真实高清预览图（位于 `docs/previews/` 目录）。如果你想换上自己的实机截图或录屏动图（GIF），直接把图片同名覆盖到 `docs/previews/` 目录，或在下方替换对应图片路径即可。

### 1. 暗房六眼主视觉与双模式切换

<p align="center">
  <img src="docs/previews/hero-cover.webp" width="100%" alt="无量空处暗房六眼主视觉" />
</p>

<p align="center">
  <img src="docs/previews/dual-mode.webp" width="100%" alt="插件内双模式自由切换" />
</p>

### 2. 四幕启动演出分镜（水墨勾线 → 暗房六眼 → 和纸破晓 → 24fps 飘发定格）

<p align="center">
  <img src="docs/previews/four-act-storyboard.webp" width="100%" alt="四幕启动演出分镜" />
</p>

> 如需追加动态演示 GIF，把录屏动图放进 `docs/previews/` 目录（例如 `demo.gif`），再按上面图片格式在下方加一行引用即可。

### 3. 2K 原画主页与水墨对话阅读栏

| 2K 原画主页实机 | 对话区水墨阅读栏 & 定制语法高亮 |
| :---: | :---: |
| ![2K 原画主页](docs/previews/home-2k.webp) | ![水墨对话区](docs/previews/chat-view.webp) |

---

## 安装方式（3 种方法任选其一）

### 方式一：最省心的「懒人法」（推荐小白）

直接复制你的 GitHub 仓库链接，发给 Antigravity 对话框并说一句：

```text
请帮我把这个 GitHub 仓库安装成我的全局 Antigravity 主题插件：
https://github.com/schenxi-137/agy-themes-unlimited-void
```

Antigravity 会自动帮你下载并放到插件目录，完成后在插件页点一下 **Apply** 即可。

### 方式二：使用 `agy` 命令行一键安装

如果你的电脑已配置 `agy` CLI，打开终端执行：

```bash
agy plugin install https://github.com/schenxi-137/agy-themes-unlimited-void
```

### 方式三：手动放置到全局插件目录

1. 点击本仓库右上角绿色按钮 **Code → Download ZIP** 下载并解压（或 `git clone`）；
2. 将解压后的 `agy-themes-unlimited-void` 整个文件夹复制到 Antigravity 全局插件目录：
   - **Windows**：`%USERPROFILE%\.gemini\config\plugins\agy-themes-unlimited-void`
   - **macOS / Linux**：`~/.gemini/config/plugins/agy-themes-unlimited-void`
3. 重启一次 Antigravity（或在 **Plugins / 插件** 页刷新），确认 **AGY Themes · Unlimited Void** 已开启。

---

## 使用方法与配置说明

### 1. 切换主题模式（无需填任何 API Key）

本插件**不需要配置任何 API Key、Token 或账号密码**。安装启用后：

1. 在 Antigravity 左侧栏进入 **插件（Plugins）** → 点击 **AGY Themes · Unlimited Void**；
2. 在 **Themes** 卡片列表中任选其一点击 **Apply**：
   - `无量空处 · Unlimited Void（24fps 动态）` — 每次打开主页/新建对话原生播放 24fps 动画；
   - `无量空处 · Unlimited Void（2K 原画）` — 2K 印刷级静态原画主页。
3. 新建一个对话（**New chat**）即可预览主页效果。随时可在 **Settings > Appearance > Preset** 切换其他主题或恢复 `Default`。

### 2. （可选，仅 Windows）启用 1440×810 无损启动片头

如果你选择了 **2K 原画** 模式，同时希望打开客户端时播放影院级 `1440×810 25fps H.264` 无损片头：

1. 进入插件目录下的 `launcher` 文件夹；
2. 右键 `Create-Shortcut.ps1` → 选择 **使用 PowerShell 运行**（或在终端执行 `powershell -ExecutionPolicy Bypass -File .\launcher\Create-Shortcut.ps1`），脚本会自动在你的桌面生成一个带 Antigravity 图标的 **「Antigravity（无量空处无损启动）」** 快捷方式；
3. 以后双击这个快捷方式启动客户端即可（播放期间点击画面或按 `Esc` 可随时跳过）。

> **如果 Antigravity 安装在非默认位置**：将插件根目录的 `.env.example` 复制一份改名为 `.env`，把 `ANTIGRAVITY_EXE=` 后面填上你的 `Antigravity.exe` 完整路径即可（例如 `ANTIGRAVITY_EXE=D:\Apps\Antigravity\Antigravity.exe`）。

---

## 常见问题排查（FAQ）

**Q1：安装完插件后，在外观预设里看不到「无量空处」，或者图标/壁纸还是旧的？**
- 桌面端会对插件目录与壁纸图片做内存缓存。请在 **插件（Plugins）** 页面把 **AGY Themes · Unlimited Void** 先关闭再重新开启一次，或直接重启一次 Antigravity 即可刷新。

**Q2：切换主题后点击「新建会话」，为什么动画只播了一遍就停住了？**
- 这是刻意设计的（`loop = 1` 单次播放后永久定格在第 81 帧高清静帧），避免写代码或对话时背景无限循环晃动分散注意力。每次切回主页或新建对话都会重新演绎一遍。

**Q3：macOS / Linux 能用吗？**
- 插件本体的两套主题（**24fps 动态版**与 **2K 原画版**）是跨平台的，**Windows / macOS / Linux 均可直接安装使用**；仅 `launcher/` 里的独立无损片头启动器依赖 Windows WPF 硬件加速，仅限 Windows 端可选使用。

---

## 开源协议

本项目基于 [MIT License](LICENSE) 开源。
