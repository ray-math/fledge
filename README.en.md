# <img src="assets/icon.png" width="36" alt=""> Fledge

**A little lift for new Mac users.**

A free native macOS utility for familiar keyboard shortcuts, Korean/English input switching, window layouts and file management.

### [⬇ Download Fledge v0.0.1](https://github.com/ray-math/fledge/releases/download/v0.0.1/Fledge-0.0.1-macos-universal-beta.zip)

macOS 13+ · Apple Silicon / Intel · ZIP 806 KB

[All releases](https://github.com/ray-math/fledge/releases) · [한국어](README.md) · [Feedback](https://github.com/ray-math/fledge/issues)

Extract the ZIP. This is an early, ad hoc-signed, unnotarized beta; macOS may refuse to open it. Do not replace an existing Baro/Fledge installation or disable macOS security protections.

## Features

- Switch between ABC and Korean two-set input with right Command; per-app input rules.
- Familiar Windows-style shortcuts and Home/End navigation.
- Window snapping and layouts.
- File shelf for temporary file references, previews, copying, ZIP and sharing.
- Optional Downloads folder sorting, scroll and trackpad preferences.

Keyboard and window controls require Accessibility permission; Input Monitoring or Downloads access may be needed. Automatic sorting is off by default. The file shelf is not backup storage. First-launch testing across devices remains outstanding.

### Homebrew (source build)

Requires Xcode Command Line Tools. No separate tap repository is needed.

```sh
brew tap ray-math/fledge https://github.com/ray-math/fledge.git
brew install --build-from-source --skip-link \
  --formula ray-math/fledge/fledge-source
```

If you previously added the old tap, untap it before tapping this explicit URL.

[GPL-3.0-only](LICENSE) · [Corresponding source](https://github.com/ray-math/fledge/releases/download/v0.0.1/Fledge-0.0.1-matching-source.tar.gz) · [SHA-256 checksums](https://github.com/ray-math/fledge/releases/download/v0.0.1/SHA256SUMS.txt)
