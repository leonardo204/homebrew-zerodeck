# homebrew-zerodeck

[zerodeck](https://deck.zerolive.co.kr) 맥 에이전트(zerodeck Agent)를 Homebrew로 설치하는 tap 저장소입니다.

```sh
brew install --cask leonardo204/zerodeck/zerodeck-agent
```

| 명령 | 내용 |
|---|---|
| `brew upgrade --cask zerodeck-agent` | 새 버전으로 업데이트 |
| `brew uninstall --cask zerodeck-agent` | 앱 삭제 |
| `brew uninstall --zap --cask zerodeck-agent` | 앱과 설정, 페어링 정보까지 삭제 |

- macOS 15 이상, Apple Silicon과 Intel을 지원합니다.
- 앱은 Developer ID 서명과 애플 공증을 받은 파일이며, [zerodeck 저장소 Releases](https://github.com/leonardo204/zerodeck/releases)에서 받습니다.

## 새 버전 반영

1. zerodeck 저장소에서 `scripts/release-agent.sh`로 공증된 zip을 만들고 Releases에 올립니다.
2. `Casks/zerodeck-agent.rb`의 `version`과 `sha256`을 바꿉니다.
