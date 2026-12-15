# RightFS Homebrew Tap

Install the [DMG Optimizer](https://github.com/RightFS/DMGOptimizer) command-line tool on macOS 13 or later (Apple Silicon or Intel):

```sh
brew install RightFS/tap/dmg-optimizer
dmg-optimizer input.dmg output.dmg --quick --jobs 4
```

If Homebrew requires explicit trust for this third-party tap:

```sh
brew tap RightFS/tap
brew trust RightFS/tap/dmg-optimizer
brew install RightFS/tap/dmg-optimizer
```

The formula installs the upstream universal CLI binary and checks its SHA-256. No GUI, purchase, Homebrew `xz` dependency or Python is required. This is a third-party tap, not part of Homebrew Core. The upstream v0.1.0 binaries are ad-hoc signed and not notarized.
