# 局域网·聊天 (LAN-Chat)

[简体中文](#简体中文) | [English](#english)

---

## 简体中文

一个基于 Node.js + Socket.IO + WebRTC 的**单文件**局域网即时通讯项目。服务端与全部前端页面（网页版、轻量版、AI 助手、人格测评、公告中心）均内嵌在 `server.js` 中，数据保存在本地 `files/` 目录，无需数据库。

> 本项目仅供技术参考与演示使用，与腾讯无关；“微信风格”仅是界面风格参考。使用 DeepSeek / Hy / Qwen 等模型辅助开发。

### ✨ 功能特性
- 💬 私聊 / 群聊 / @提及 / 引用 / 撤回 / 已读回执 / 输入中 / 消息翻译（20+ 语言含文言文）
- 🎤 语音消息（含 iOS 兼容）、语音/视频通话（WebRTC，跨公网需隧道且限局域网）
- 🤖 `/ai` AI 助手页面（可配置 OpenAI 兼容接口，多会话）
- 🧭 `/mbti` 人格测评（可将结果保存到账号）
- 📢 `/notice` 公告中心（管理员发布，主界面与轻量版弹窗展示）
- ⌚ `/lite` 轻量版（适合手表/小屏设备，支持语音、翻译）
- 🗺️ `/all` 路由列表（命令行 `allroute on` 开启）
- 🧧 红包 / 钱包 / 空间动态 / 音乐库 / 文件传输
- 🛡️ 防攻击、风控、只读模式、IP 封禁、管理员面板
- 👥 好友体系（申请/同意/删除/自动同意）、在线用户与好友界面分离、名片
- 🗳️ 群投票、群文件、群相册（支持删除与上传者名片）
- 🧰 小工具（计算器 / 播放器 / 录音机 / 时钟）
- 🔔 举报与处罚（警告 / 禁言 / 封禁及自定义时长），安全通知在系统会话展示
- 🧪 浏览器聊天记录缓存（实验性，设置中开启与一键清空）、跨年彩蛋

### 🚀 快速开始

**1. 安装 Node.js**（v18+，推荐 v20/v22）：https://nodejs.org

**2. 安装依赖**

```bash
npm install
```

**3. 启动服务器**

双击 `start.bat`（Windows），或执行：

```bash
node --expose-gc --max-old-space-size=1024 server.js
```

启动后**不要关闭服务端窗口**。

**4. 访问**

浏览器打开 https://localhost:3000 （首次会有自签名证书提示，选择继续）。
局域网内其它设备访问 https://<本机IP>:3000 ，需放行防火墙 3000 端口；备用 HTTP 下载端口为 3001（主端口 + 1）。
可通过环境变量自定义端口：`PORT=3005 HTTP_DL_PORT=3006 node server.js`（`server.js` 不写死测试端口）。

> 域名、隧道设置、证书、聊天记录等全部保存在 `files/` 目录；`server.js` 不硬编码任何域名。

### 🌐 公网访问（可选，cloudflared 临时隧道）

1. 从 https://github.com/cloudflare/cloudflared/releases 下载 `cloudflared.exe` 放到本目录。
2. 服务端命令行输入 `domain 你的域名.com` 保存域名（写入 `files/domain.txt`）。
3. 输入 `tunnel auto named lan-chat` 启动隧道。
4. 或使用临时随机域名：`cloudflared tunnel --url https://127.0.0.1:3000 --no-tls-verify`。

### ⚙️ 服务端命令

在服务端窗口输入 `help` 查看全部命令。常用：

| 命令 | 说明 |
|---|---|
| `list` / `users` | 在线 / 全部用户 |
| `announce <内容>` | 全局公告 |
| `domain <域名>` | 设置保存域名（存 files/domain.txt） |
| `aiapi <baseurl> <apikey>` | 设置 AI 翻译/对话接口（OpenAI 兼容） |
| `allroute on\|off` | 开启/关闭 `/all` 路由 |
| `readonly on\|off` | 只读模式 |
| `restart` / `stop` | 保存并重启 / 关闭服务 |

### 📁 目录结构

```
server.js        # 单文件服务端 + 全部前端页面
start.bat        # Windows 启动脚本
package.json     # 依赖清单
files/           # 运行时数据（域名、证书、聊天记录、配置等，首次启动自动生成）
```

### ⚠️ 注意事项
- 通话功能基于 WebRTC，**仅限局域网**；经 cloudflared 隧道访问时会被服务端拒绝通话。
- 翻译功能默认使用公开接口，可在 `/ai` 或命令行 `aiapi` 配置自己的 OpenAI 兼容接口。
- 请妥善保管 `files/` 中的证书与密钥，不要上传私有数据。

---

## English

A **single-file** LAN instant-messaging demo built with Node.js, Socket.IO and WebRTC. The server and every front-end page (web app, lite watch UI, AI assistant, MBTI test, notice center) are embedded in `server.js`. All data lives locally in `files/`; no database required.

> This project is for technical reference and demonstration only, and is not affiliated with Tencent. The “WeChat style” is only a UI style reference. Developed with the help of DeepSeek / Hy / Qwen models.

### ✨ Features
- 💬 Direct & group chat, @mentions, quotes, recall, read receipts, typing indicator, message translation (20+ languages incl. Classical Chinese)
- 🎤 Voice messages (iOS compatible), voice/video calls (WebRTC; LAN only when using a tunnel)
- 🤖 `/ai` AI assistant page (OpenAI-compatible API, multiple sessions)
- 🧭 `/mbti` personality test (save results to your account)
- 📢 `/notice` notice center (admin publishes; popup on web & lite UI)
- ⌚ `/lite` lightweight UI for watches / small screens (voice & translation supported)
- 🗺️ `/all` route list (enable with `allroute on` in the server console)
- 🧧 Red packets / wallet / moments / music library / file transfer
- 🛡️ Attack guard, risk control, read-only mode, IP bans, admin panel
- 👥 Friends system, online users & friends separated, profile cards
- 🗳️ Group polls, files & albums (deletable, uploader profile cards)
- 🧰 Built-in tools (calculator / player / recorder / clock)
- 🔔 Reports & punishments (warn / mute / ban with duration), safety notices in System chat
- 🧪 Experimental browser chat cache (toggle & clear in Settings), New Year easter egg

### 🚀 Quick Start

**1. Install Node.js** (v18+, v20/v22 recommended): https://nodejs.org

**2. Install dependencies**

```bash
npm install
```

**3. Start the server**

Double-click `start.bat` (Windows), or run:

```bash
node --expose-gc --max-old-space-size=1024 server.js
```

**Do not close the server window** while using the app.

**4. Open the app**

Visit https://localhost:3000 (accept the self-signed certificate on first run).
Other LAN devices use https://<your-IP>:3000 (allow port 3000 through the firewall). A backup HTTP download port runs on 3001 (main port + 1).
Customize ports via environment variables: `PORT=3005 HTTP_DL_PORT=3006 node server.js` (no test ports are hard-coded in `server.js`).

> Domain, tunnel settings, certificates and chat history are all stored in `files/`. No domain is hard-coded in `server.js`.

### 🌐 Public access (optional, cloudflared)

1. Download `cloudflared.exe` from https://github.com/cloudflare/cloudflared/releases and place it here.
2. In the server console run `domain your.domain.com` (saved to `files/domain.txt`).
3. Run `tunnel auto named lan-chat` to start the tunnel.
4. Or use a temporary random domain: `cloudflared tunnel --url https://127.0.0.1:3000 --no-tls-verify`.

### ⚙️ Server commands

Type `help` in the server console for all commands. Common ones:

| Command | Description |
|---|---|
| `list` / `users` | Online / all users |
| `announce <text>` | Global announcement |
| `domain <domain>` | Set and save domain (files/domain.txt) |
| `aiapi <baseurl> <apikey>` | Set OpenAI-compatible AI API for translation/chat |
| `allroute on\|off` | Enable/disable the `/all` route |
| `readonly on\|off` | Read-only mode |
| `restart` / `stop` | Save & restart / stop the server |

### 📁 Structure

```
server.js        # Single-file server + all front-end pages
start.bat        # Windows launcher
package.json     # Dependency list
files/           # Runtime data (domain, certs, history, config; generated on first run)
```

### ⚠️ Notes
- Calls use WebRTC and are **LAN-only**; calls are rejected when accessed through a cloudflared tunnel.
- Translation uses a public endpoint by default; configure your own OpenAI-compatible API via `/ai` or the `aiapi` command.
- Keep `files/` private — it contains certificates and keys. Do not upload private data.

---

MIT-style license for this demo project. See LICENSE if provided.
