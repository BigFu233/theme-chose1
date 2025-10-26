# Netlify 一键部署

为当前静态站点添加了 Netlify 部署支持：
- `netlify.toml`：发布目录为项目根目录，并将根路径重写到 `主题抽取.html`。
- `deploy_netlify.ps1`：PowerShell 脚本，自动安装 Netlify CLI（如未安装），处理登录/令牌，并一键部署。

## 快速开始（推荐：脚本一键部署）
1. 打开 PowerShell，进入项目根目录：
   ```powershell
   cd e:\Users\mac\Desktop\theme
   ```
2. 运行生产部署（真实可访问 URL）：
   ```powershell
   PowerShell -ExecutionPolicy Bypass -File .\deploy_netlify.ps1 -Prod
   ```
   - 不加 `-Prod` 为草稿预览部署。
   - 首次部署可能提示选择或创建站点（若未设置 `NETLIFY_SITE_ID`）。

### 可选：无交互全自动部署
设置环境变量后，脚本可无交互完成部署：
```powershell
setx NETLIFY_AUTH_TOKEN "<你的 Netlify 个人访问令牌>"
setx NETLIFY_SITE_ID "<你的 Netlify 站点 ID>"
```
- 获取令牌：Netlify -> User settings -> Applications -> Personal access tokens。
- 获取站点 ID：进入站点 -> Site settings -> General -> Site information（API ID）。

## 备用方案：无代码仓库的一键按钮
如果暂时没有仓库，可使用 Netlify Drop 一键上传：

[![Deploy to Netlify](https://www.netlify.com/img/deploy/button.svg)](https://app.netlify.com/drop)

打开链接后，将本项目文件夹拖拽上传即可完成部署。

## 配置说明
- `netlify.toml` 中的重写规则：
  ```toml
  [[redirects]]
  from = "/"
  to = "/主题抽取.html"
  status = 200
  force = true
  ```
  这样访问根路径 `/` 时会直接显示 `主题抽取.html`。

## 目录与入口
- 项目根：`e:\Users\mac\Desktop\theme`。
- 主页面：`主题抽取.html`（通过重写规则作为首页）。

## 故障排查
- PowerShell 阻止执行脚本：使用 `-ExecutionPolicy Bypass` 运行或在管理员窗口执行：
  ```powershell
  Set-ExecutionPolicy RemoteSigned -Scope CurrentUser
  ```
- 未安装 Node/npm：请先安装 Node.js（含 npm），或手动安装 Netlify CLI：
  ```powershell
  npm i -g netlify-cli
  ```
- 部署失败（令牌/站点）：检查 `NETLIFY_AUTH_TOKEN` 与 `NETLIFY_SITE_ID` 是否正确。