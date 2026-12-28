# <img src="assets/icon.png" width="36" alt=""> Fledge

**맥린이를 위한 작은 날갯짓.**

윈도우에서 익숙했던 단축키, 한영 전환, 창 배치와 파일 정리를 한곳에서. 복잡한 설정 없이 필요한 기능만 켜서 쓰는 무료 macOS 앱입니다.

### [⬇ Fledge 다운로드 (v0.0.1)](https://github.com/ray-math/fledge/releases/download/v0.0.1/Fledge-0.0.1-macos-universal-beta.zip)

macOS 13 이상 · Apple Silicon / Intel · ZIP 806 KB

[모든 버전](https://github.com/ray-math/fledge/releases) · [English](README.en.md) · [피드백](https://github.com/ray-math/fledge/issues)

압축을 풀면 `Fledge.app`이 나옵니다. 초기 미공증 베타라 macOS에서 실행이 제한될 수 있습니다. 기존 Baro/Fledge를 덮어쓰거나 보안 기능을 끄지 마세요.

## 이런 기능이 있어요

- 오른쪽 Command로 한영 전환, 앱별 입력 언어 설정
- Ctrl+C/V/X, Home/End 등 익숙한 키 사용
- 창을 반·3·4분할하고 레이아웃 저장 및 복원
- 파일을 선반에 모아 복사·미리보기·ZIP·공유
- 다운로드 폴더 자동 정리와 스크롤·트랙패드 설정

## Homebrew

Xcode Command Line Tools가 필요한 소스 빌드 방식입니다.

```sh
brew tap ray-math/fledge https://github.com/ray-math/fledge.git
brew install --build-from-source --skip-link \
  --formula ray-math/fledge/fledge-source
```

별도 Homebrew 저장소는 필요하지 않습니다. 기존 탭을 추가한 사용자는 기존 탭을 제거한 뒤 위의 주소를 지정해 다시 추가하세요.

## 참고

키보드와 창 제어에는 손쉬운 사용 권한이 필요하며, 환경에 따라 입력 모니터링과 다운로드 폴더 접근 권한도 필요할 수 있습니다. 자동 정리는 기본적으로 꺼져 있고 파일 선반은 백업 기능이 아닙니다. 현재 입력 전환은 ABC와 한국어 두벌식을 지원합니다.

비대화형 검사와 통합 빌드는 완료했지만 실제 다양한 기기에서의 첫 실행과 권한 설정 검증은 아직 남아 있습니다.

[GPL-3.0-only](LICENSE) · [대응 소스](https://github.com/ray-math/fledge/releases/download/v0.0.1/Fledge-0.0.1-matching-source.tar.gz) · [SHA-256](https://github.com/ray-math/fledge/releases/download/v0.0.1/SHA256SUMS.txt)
