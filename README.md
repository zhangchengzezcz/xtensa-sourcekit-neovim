# Xtensa SourceKit for Neovim
个人实验项目 / Independent personal project

An editor integration for an **existing** Embedded Swift / CESPIDF ESP32-S3
build on an Apple silicon Mac. It feeds the real compiler arguments to Xcode's
SourceKit-LSP and loads a local Xtensa in-process SourceKit. The integration
does not install a toolchain, build firmware, or flash a board.

## Prerequisites and usage

- Xcode with SourceKit-LSP and its service/client plugins.
- An Xtensa build that includes `bin/swiftc` and
  `lib/sourcekitdInProc.framework/sourcekitdInProc`.
- Python 3, Neovim with built-in `vim.lsp.config` and completion support, and an
  already built CESPIDF project with a native SwiftPM `description.json`.

From your CESPIDF Swift package root, use your actual build environment:

```sh
source .build/cespidf/esp32s3-release/environment.sh
plan="$CESPIDF_SWIFTPM_SCRATCH/$CESPIDF_TARGET_TRIPLE/$CESPIDF_SWIFT_CONFIGURATION/description.json"
/path/to/xtensa-nvim /path/to/swift-macosx-arm64 "$plan" Sources/YourTarget/Main.swift
```

In insert mode use **Ctrl+Space** for completion. In normal mode use **K** for
hover and **gd** for definition. Rebuild the project and reopen Neovim after
changing build settings or adding files. Generated files are under
`.build/xtensa-nvim`. Compiler and plugin compatibility can vary with Xcode
updates. Project-wide indexing, references, and rename are not guaranteed.

## Credit and scope

- **Gonzalo Larralde** created the experimental [Swift Xtensa toolchain](https://github.com/gonzalolarralde/swift-xtensa) and the [CESPIDF integration](https://github.com/gonzalolarralde/CESPIDF).
- [Swift](https://github.com/swiftlang/swift), [SourceKit-LSP](https://github.com/swiftlang/sourcekit-lsp),
  [ESP-IDF](https://github.com/espressif/esp-idf), and [Neovim](https://github.com/neovim/neovim)
  remain separate upstream projects, with their own contributors and licenses.

This repository only contains the editor glue. It is not affiliated with,
endorsed by, or an official distribution of the upstream projects. No upstream
source archive, Xcode components, SDK, firmware, or generated binaries are
redistributed. Refer to each original project for its license, copyright
notices, official releases, and support. The MIT license here applies only
to the integration files in this repository; it does not change upstream rights.
