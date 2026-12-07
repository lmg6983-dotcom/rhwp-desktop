# rhwp-desktop 전체 빌드: rhwp(서브모듈) WASM -> rhwp-studio -> Tauri 설치 파일(NSIS).
# 필요: Git, Rust(rustup), wasm-pack 0.15, Node.js, Visual Studio C++ Build Tools.
#   powershell -ExecutionPolicy Bypass -File build.ps1 [-SkipWasm]
param([switch]$SkipWasm)
$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot
$rhwp = Join-Path $root 'rhwp'

function Invoke-Step($what, [scriptblock]$block) {
  Write-Host "==> $what"
  & $block
  if ($LASTEXITCODE -ne 0) { throw "$what failed (exit $LASTEXITCODE)" }
}

Push-Location $root
try {
  if (-not (Test-Path (Join-Path $rhwp 'Cargo.toml'))) {
    Invoke-Step 'rhwp 서브모듈 받기' { git submodule update --init --depth 1 rhwp }
  }

  Push-Location $rhwp
  try {
    if (-not $SkipWasm) {
      Invoke-Step 'WASM (wasm-pack)' { wasm-pack build --target web --release }
    }
    Copy-Item assets\logo\favicon.ico rhwp-studio\public\favicon.ico -Force

    Push-Location rhwp-studio
    try {
      if (-not (Test-Path node_modules)) { Invoke-Step 'studio npm ci' { npm ci --no-audit --no-fund } }
      Invoke-Step 'studio vite build' { npx vite build }
    } finally { Pop-Location }
  } finally { Pop-Location }

  if (-not (Test-Path node_modules)) { Invoke-Step 'desktop npm install' { npm install --no-audit --no-fund } }
  Invoke-Step 'tauri build' { npx tauri build }
  Get-ChildItem target\release\bundle\nsis\*.exe | ForEach-Object { Write-Host "Installer: $($_.FullName)" }
} finally { Pop-Location }
