<div align="center">

# 🖋️ rhwp-desktop

**한글(HWP·HWPX) 문서를 브라우저 없이 여는 가벼운 Windows 편집기**

[rhwp](https://github.com/edwardkim/rhwp) 엔진과 rhwp-studio 편집기를 Tauri 2 + WebView2 창에 담았습니다.

[![Platform](https://img.shields.io/badge/platform-Windows%2010%2B-0078D6?logo=windows)](#-설치)
[![Tauri](https://img.shields.io/badge/Tauri-2-24C8DB?logo=tauri)](https://tauri.app)
[![Engine](https://img.shields.io/badge/engine-rhwp-orange?logo=rust)](https://github.com/edwardkim/rhwp)
[![License](https://img.shields.io/badge/license-MIT-green)](#-라이선스)

[설치](#-설치) · [기능](#-기능) · [빌드](#-직접-빌드) · [구조](#-구조)

</div>

---

## ✨ 기능

| | |
|---|---|
| 📂 **탐색기에서 바로 열기** | `.hwp` · `.hwpx` · `.hml` 더블클릭으로 열고, 같은 파일에 그대로 저장 |
| 💾 **익숙한 파일 대화창** | 열기·다른 이름으로 저장은 rhwp-studio 의 대화창 그대로 |
| 🛡️ **닫기 전 확인** | 저장하지 않은 변경이 있으면 창을 닫을 때 물어봄 |
| 🔤 **웹 글꼴 내장** | 글꼴이 없는 PC 에서도 대체 글꼴로 문서를 보여 줌 |
| 🪶 **가벼운 설치** | 현재 사용자 설치, 관리자 권한 불필요 (WebView2 는 필요할 때만 받음) |

## 📦 설치

[**Releases**](../../releases) 에서 `rhwp_<버전>_x64-setup.exe` 를 받아 실행하세요.

> [!NOTE]
> 설치 파일은 코드 서명이 없어 Windows SmartScreen 경고가 뜹니다.
> **추가 정보 → 실행** 을 누르면 설치됩니다.

## 🛠️ 직접 빌드

필요: Git, [rustup](https://rustup.rs), [wasm-pack](https://rustwasm.github.io/wasm-pack/) 0.15, Node.js 22, Visual Studio C++ Build Tools

```powershell
git clone --recurse-submodules https://github.com/lmg6983-dotcom/rhwp-desktop.git
cd rhwp-desktop
powershell -ExecutionPolicy Bypass -File build.ps1
```

설치 파일: `target\release\bundle\nsis\rhwp_<버전>_x64-setup.exe`
WASM 이 이미 `rhwp\pkg\` 에 있으면 `-SkipWasm` 으로 건너뛸 수 있습니다.

### 🚀 릴리스 자동화

`v*` 태그를 올리거나 **Actions → Windows 설치 파일 → Run workflow** 를 실행하면
Windows 러너가 설치 파일을 빌드해 같은 이름의 Release 에 첨부합니다.

## 🧭 구조

```
rhwp-desktop/
├── rhwp/              ← 서브모듈: 문서 엔진 + rhwp-studio 편집기
├── src/main.rs        ← WebView2 창, 명령줄로 받은 파일 읽기·쓰기
├── src/desktop-shim.js← 창에 주입하는 파일 연결 shim
├── tauri.conf.json    ← 파일 연결(.hwp/.hwpx/.hml)·NSIS 설정
└── build.ps1          ← WASM → studio → 설치 파일
```

이 저장소는 rhwp 의 **다운스트림** 앱입니다. 문서를 읽고 그리는 엔진과 편집기의 공통 기능은
[rhwp 본 저장소](https://github.com/edwardkim/rhwp) 에서 개발하고, 여기서는 Windows 앱 셸·설치
프로그램·파일 연결만 다룹니다.
`rhwp/` 서브모듈은 아직 업스트림에 들어가지 않은 공통 개선을 담은
[포크의 `desktop-app` 브랜치](https://github.com/lmg6983-dotcom/rhwp/tree/desktop-app)를 가리키며,
업스트림에 반영되는 대로 본 저장소로 옮깁니다.

## 📄 라이선스

MIT. 함께 배포하는 웹 글꼴의 라이선스는 설치 폴더의 `fonts/licenses` 를 참고하세요.
