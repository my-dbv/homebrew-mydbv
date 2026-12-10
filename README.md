# homebrew-mydbv

MyDbv Homebrew Tap: the MyDbv macOS app and the `mydbv` command line tool.
MyDbv designs MySQL and PostgreSQL schemas as diagrams. A model is one JSON file (`.mydbv`) that a team edits together with Git.
This repository also hosts the release files (GitHub Releases).

## Setup

```bash
brew tap my-dbv/mydbv
brew trust --tap my-dbv/mydbv
```

## Install

```bash
brew install --cask mydbv
```

This installs the macOS app and links the `mydbv` command line tool that comes inside the app; they always have the same version.
Apple silicon and macOS 14 (Sonoma) or later only.
Without Homebrew, download [`MyDbv.dmg`](https://github.com/my-dbv/homebrew-mydbv/releases/latest/download/MyDbv.dmg) from the latest release.
Every file is signed with a Developer ID and notarized by Apple.

## Upgrade

The app updates itself (Settings > About). Homebrew leaves it to the app, so `brew upgrade` skips it; to have Homebrew upgrade it anyway:

```bash
brew upgrade --cask --greedy mydbv
```

## Uninstall

```bash
brew uninstall --cask mydbv         # the app and the CLI link
brew uninstall --cask --zap mydbv   # also recent files, window places, this Mac's connections and recovery copies
```

Model files (`.mydbv`) are never removed.

## 한국어

```bash
# 처음 한 번
brew tap my-dbv/mydbv
brew trust --tap my-dbv/mydbv

# 설치 (앱과 명령줄 도구 mydbv)
brew install --cask mydbv

# 업그레이드: 앱이 스스로 업데이트하므로 보통은 필요 없다
brew upgrade --cask --greedy mydbv

# 제거 (--zap은 최근 파일·창 자리·이 Mac의 접속·복구 사본까지. 모델 파일은 지우지 않음)
brew uninstall --cask mydbv
```

앱과 앱 안에 든 `mydbv` 명령줄 도구가 함께 설치되고 버전도 늘 같습니다. Apple silicon, macOS 14 이상만 지원합니다.
"untrusted tap" 메시지가 나오면 `brew trust --tap my-dbv/mydbv`를 실행합니다.

## Releases

| Tag | Files | Cask |
|---|---|---|
| `app-v<version>` | `MyDbv.dmg`: the macOS app (arm64) with the `mydbv` CLI inside. `MyDbv.app.tar.gz`, `MyDbv.app.tar.gz.sig`, `latest.json`: the app's own update feed | `mydbv` |

The latest app release is always marked as "Latest", so
`https://github.com/my-dbv/homebrew-mydbv/releases/latest/download/MyDbv.dmg` always points to the newest app,
and the app checks `…/releases/latest/download/latest.json` for updates.
Publishing a release runs `.github/workflows/update-casks.yml`, which updates `version` and `sha256` of the cask.
