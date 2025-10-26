Param(
    [string]$Dir = ".",
    [switch]$Prod
)

function Ensure-NetlifyCLI {
    if (-not (Get-Command netlify -ErrorAction SilentlyContinue)) {
        Write-Host "Netlify CLI 未安装，正在通过 npm 全局安装..." -ForegroundColor Yellow
        npm i -g netlify-cli
    } else {
        Write-Host "已检测到 Netlify CLI。" -ForegroundColor Green
    }
}

Ensure-NetlifyCLI

if ($env:NETLIFY_AUTH_TOKEN) {
    Write-Host "检测到 NETLIFY_AUTH_TOKEN，使用无登录模式。" -ForegroundColor Green
} else {
    Write-Host "未检测到 NETLIFY_AUTH_TOKEN，将启动交互式登录。" -ForegroundColor Yellow
    netlify login
}

$deployArgs = @("deploy", "--dir", $Dir)
if ($Prod) { $deployArgs += "--prod" }

if ($env:NETLIFY_SITE_ID) {
    $deployArgs += @("--site", $env:NETLIFY_SITE_ID)
}

Write-Host "开始部署：netlify $($deployArgs -join ' ')" -ForegroundColor Cyan
netlify @deployArgs