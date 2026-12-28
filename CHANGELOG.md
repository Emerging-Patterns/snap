# Changelog

## [1.7.0](https://github.com/Emerging-Patterns/snap/compare/v1.6.0...v1.7.0) (2026-12-28)


### Bug Fixes

* a program can hold two versions of snap ([#59](https://github.com/Emerging-Patterns/snap/issues/59)) ([0711fd5](https://github.com/Emerging-Patterns/snap/commit/0711fd515c28b76f41fd51fb90954dccaa1dd76a))

## [1.6.0](https://github.com/Emerging-Patterns/snap/compare/v1.5.0...v1.6.0) (2026-11-16)


### Bug Fixes

* **lint:** clear bolt 1.65 findings (ez 1.16.0, bolt 1.65.0) ([7ea64df](https://github.com/Emerging-Patterns/snap/commit/7ea64df45567c3eb2ce8786e091f0a87828b3a82))

## [1.5.0](https://github.com/Emerging-Patterns/snap/compare/v1.4.0...v1.5.0) (2026-10-25)


### Features

* **nix:** build and check on x86_64-linux, aarch64-linux and aarch64-darwin ([#41](https://github.com/Emerging-Patterns/snap/issues/41)) ([0f68334](https://github.com/Emerging-Patterns/snap/commit/0f68334b0a60e423720a563527e30c4d3268099b))

## [1.4.0](https://github.com/Emerging-Patterns/snap/compare/v1.3.0...v1.4.0) (2026-10-25)


### Bug Fixes

* **par:** build on macOS ([#39](https://github.com/Emerging-Patterns/snap/issues/39)) ([ce45e94](https://github.com/Emerging-Patterns/snap/commit/ce45e940d002abe8778876b90813ca158a9445bf))

## [1.3.0](https://github.com/Emerging-Patterns/snap/compare/v1.2.0...v1.3.0) (2026-10-23)


### Bug Fixes

* port to bend 2.0.38 ([#32](https://github.com/Emerging-Patterns/snap/issues/32)) ([65b7024](https://github.com/Emerging-Patterns/snap/commit/65b702404c7bd72cd1c323c1b356131ba47674cc))

## [1.2.0](https://github.com/Emerging-Patterns/snap/compare/v1.1.0...v1.2.0) (2026-09-30)


### Bug Fixes

* fuels from their inputs; bolt v1.12.0 ([#28](https://github.com/Emerging-Patterns/snap/issues/28)) ([bc0e317](https://github.com/Emerging-Patterns/snap/commit/bc0e3172c2fb65c8c20000cc1120c742b0b2ca0f)), closes [#24](https://github.com/Emerging-Patterns/snap/issues/24)

## [1.1.0](https://github.com/Emerging-Patterns/snap/compare/v1.0.0...v1.1.0) (2026-09-25)


### Bug Fixes

* bend 2.0.28 (effect registration) ([#19](https://github.com/Emerging-Patterns/snap/issues/19)) ([fcdb7e1](https://github.com/Emerging-Patterns/snap/commit/fcdb7e1d6ae03013102647899afe6b97f541e73a))

## [1.0.0](https://github.com/Emerging-Patterns/snap/compare/v0.1.0...v1.0.0) (2026-09-24)


### ⚠ BREAKING CHANGES

* the effect wires and argv handling changed as above, and path imports go through main.bend at the package root. The hub name changes.

### Features

* bring snap under a machine-checked spec, with main.bend + src/ layout ([#13](https://github.com/Emerging-Patterns/snap/issues/13)) ([d1ae12c](https://github.com/Emerging-Patterns/snap/commit/d1ae12cfb2d8fd585bb0712cd4a4f15561853933))
