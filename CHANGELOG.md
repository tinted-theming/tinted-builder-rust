# Changelog

## [Unreleased]

### Added

- Expose a `slug-underscored` variable, matching `scheme-slug-underscored`
- Expose `slug-underscored-uppercase` and `scheme-slug-underscored-uppercase`
  variables, such as `SILK_LIGHT`, for building constant names
- Add `build --prune` flag which deletes previously generated themes, or
  unknown files in out directory, of files that aren't recognised. Renaming a
  scheme previously left the old theme behind in every template repository
  indefinitely. Pruning is limited to files matching a template config entry's
  own `filename` pattern, skips scheme systems that generated nothing in the same
  run, and only runs once every config entry has been generated successfully.
  Patterns with nothing in front of the scheme slug, such as
  `{{ scheme-slug }}.md`, are never pruned, so files like `README.md` are left
  alone.

### Changed

- **Breaking (library):** `operation_build::build()` takes a new `prune`
  argument before `is_quiet`.

## [0.21.0] - 2026-06-15

### Fixed

- `build` no longer fails with `E111` on non-scheme files in the schemes
  directory (e.g. `LICENSE`, `README.md`) or on hidden entries such as
  `.yamllint.yml` / `.github/**`; these are skipped during discovery. Files
  with an unrecognized extension *inside* a `base16`/`base24`/`tinted8`
  directory still surface an error.

### Added

- Expose `get_scheme_files_by_name()` for `<system>/`-subdir keyed scheme
  discovery, so downstreams can share one walker implementation.

## [0.20.1] - 2026-05-04

### Fixed

- Fix bug where empty-dir error output is not behind a silence flag

## [0.20.0] - 2026-05-03

### Changed

- Updated to tinted-builder `0.16.0` lib

## [0.19.0] - 2026-04-30

### Changed

- Updated to tinted-builder `0.15.0` lib

## [0.18.0] - 2026-04-19

### Changed

- Updated to tinted-builder `0.14.0` lib

## [0.17.0] - 2026-04-19

### Changed

- Updated to tinted-builder `0.13.0` lib

## [0.16.0] - 2026-04-19

### Changed

- Updated to tinted-builder `0.12.0` lib

## [0.15.3] - 2026-04-19

### Fixed

- Fix missing `scheme.slug` support in `templates/config.yaml` file

## [0.15.2] - 2026-04-19

### Fixed

- Fix `scheme.system` and `scheme.slug` support in `templates/config.yaml` file

## [0.15.1] - 2026-04-19

### Fixed

- Have default `--ignore`s set to `**/*.md`, `**/.*` and `**/LICENSE` but is
  overwridden when the user uses `--ignore`

## [0.15.0] - 2026-04-19

### Added

- Build support for Tinted8 schemes, including semver validation of
  `supports.tinted8-styling` and `supports.tinted8-builder` in
  `templates/config.yaml`.
- Add repeatable `--ignore/-i` globs to skip scheme files in the schemes
  directory.
- List generation for Base16/Base24 and Tinted8 via yaml template config
  `options.list` with `schemes` array provided to mustache.
- Docs: Add `specs/builder.md` and `specs/styling.md` references; expand
  READMEs with Tinted8 usage and template variables.
- Tests: Add Tinted8 unit tests in library and build-flow tests in CLI

### Changed

- **BREAKING**: Rename schemes `system-version` property to
  `supports.styling-spec` as per spec `0.2.0-beta2`
- **BREAKING**: Tinted8 scheme `family`, `style`, and `variant` now live under
  the `meta` object, aligning with spec 0.2.0.
- **BREAKING**: `--schemes-dir` is no longer repeatable; use `--ignore` to skip files
  instead.
- Improve errors and messages around missing/invalid template config and
  tinted8 compatibility.

### Fixed

- Add explicit error codes and validations for Tinted8 flows:
  `E300`/`E301`/`E302` (missing `supports` entries), `E303` (missing mustache),
  `E305` (missing/invalid config), `E400` (no schemes), plus `E110`/`E111` for
  unknown systems/invalid files.
- Library: Improve error detail when deriving colors for Tinted8 palettes.
- Library: Fix `attribute_name` syntax key mapping to `attribute-name`.

### Removed

- **BREAKING**: Library: Remove `list`, `listbase16`, and `listbase24` scheme
  systems and their `SchemeSystem` enum variants. `SchemeSystem::from_str` no
  longer accepts these values. Use the yaml config `options.list` flow for list
  generation instead.

## [0.14.1] - 2026-01-30

### Fixed

- Update tinted-builder lib which includes bug fix where color `dec` values
  aren't correctly calculated introduced in last release

## [0.14.0] - 2025-11-04

### Changed

- Update dependencies
- Optimise and clean up code

## [0.13.2] - 2025-09-08

### Fixed

- Fix a bug where `sync` subcommand fails if `git` isn't present on `PATH`

## [0.13.1] - 2025-03-24

### Fixed

- Fix bug where double hash is printed for hex values with `Base16Scheme`
  `fmt::Display`

## [0.13.0] - 2025-03-24

### Added

- Add support for `list`, `listbase16` and `listbase24` scheme systems
  for use in the `templates/config.yaml` file to add a `schemes` list to
  mustache context to be able to list scheme information in a single
  file.

### Changed

- Change `get_scheme_files` and `SchemeFile::new` type arguments from `&Path` to
  `impl AsRef<Path>` to allow for more flexibility

### Fixed

- In tests, use `CARGO_BIN_EXE_tinted-builder-rust` env var for the
  binary path instead of assuming it exists in `./target/release`
  directory

## [0.12.1] - 2024-10-06

### Fixed

- Fix bug where CLI gives an error if `output` or `extension`
  `template/config.yaml` properties are empty

## Changed

- BREAKING: Remove `tinted_builder` exports since they should be
  imported from `tinted_builder` crate itself
- Export `get_scheme_files` to allow Rust users to get a
  `&'static [SchemeFile]` from a directory

## [0.12.0] - 2024-10-05

## Changed

- BREAKING: Remove `tinted_builder` exports since they should be
  imported from `tinted_builder` crate itself
- Export `get_scheme_files` to allow Rust users to get a
  `&'static [SchemeFile]` from a directory

## [0.11.1] - 2024-10-02

## Fixed

- Add missing support for `filename` config.yaml property as per 0.11.2
  builder specification

## [0.11.0] - 2024-09-07

## Added

- Add support for proposed 0.12.0 builder spec by adding 16bit rgb
  colour variables to the mustache context

## [0.10.1] - 2024-09-03

## Fixed

- Fix bug where `templates/config.yaml` extension property is always
  prepended by a period `.`. The property is now considered the full
  extension.

## [0.10.0] - 2024-08-28

## Changed

- Breaking change: `tinted-builder` library includes an API change and
  `tinted-builder-rust` now exports the new `tinted-builder` API
- Breaking change: Use `SchemeSystem` and `SchemeVariant` enums for
  scheme `system` and `variant` properties respectively instead of using
  string values
- Schemes are not required to be in directories named after the scheme
  `system`. Any `.yaml` or `.yml` scheme file will be collected into the
  scheme system based on the `system` property defined in the scheme
  file. Current supported systems are `base16` and `base24`

## Added

- Support for `0.11.1` Tinted Theming builder specification. Dotfile
  (`.*.yaml` and `.*.yml`) will be ignored
- Documentation for public operation functions

## Removed

- Remove deprecated `render_to_file` `Template` method

## [0.9.5] - 2024-08-24

## Fixed

- Bump tinted-builder version

## [0.9.4] - 2024-08-24

## Fixed

- Use latest tinted-builder which fixes bug where `{{base0X-dec-r|g|b}}`
  renders `0`

## [0.9.3] - 2024-07-12

### Updated

- Use latest tinted-builder lib which includes patch fixes

## [0.9.2] - 2024-07-12

### Fixed

- Use latest tinted-builder lib which does not generate schemes with
  a hash prefix value

## [0.9.1] - 2024-06-24

### Fixed

- Fix bug where `--quiet` flag was ignored during a `git pull`

## [0.9.0] - 2024-06-23

### Added

- Add `--sync` flag for the `build` subcommand to sync before building

## [0.8.0] - 2024-06-23

### Added

- Add `--quiet` flag for the `sync` subcommand to silence stdout

## [0.7.0] - 2024-06-22

### Added

- Add `--quiet` flag for the `build` subcommand to silence stdout

### Changed

- Remove requirement that all output dir files need the same extension

## [0.6.1] - 2024-06-22

### Changed

- Use latest `tinted-builder` crate

### Fixed

- Allow output directories to contain any extension registered in the
  template config.yaml

## [0.6.0] - 2024-06-11

### Changed

- Update to the latest ribboncurls

## [0.5.0] - 2024-05-16

### Changed

- Use latest `tinted-builder` lib which removes dependency on all 
  BSD-3-Clause licensed packages

## [0.4.0] - 2024-05-03

### Changed

- Split the tinted-builder-rust cli and library into two different
  packages.

## [0.3.0] - 2024-04-01

### Changed

- Changed from GPL-3 to MIT or Apache-2.0 license

## [0.2.2] - 2024-03-27

### Fixed

- Fixed bug where required `build` arg was not required to be there

## [0.2.1] - 2024-03-11

### Fixed

- Generated files should not end with a new line

## [0.2.0] - 2024-03-11

### Added

- Github tests workflow for PRs and merges to main branch
- Homebrew installation instructions
- Release binary installation instructions
- Ensure rendered output contains a new line at end of file
- Add error when a template config mustache file is not found

### Fixed

- Fix bug where `template/config.yaml` extension value isn't checked
  properly when the extension has a dot: eg `extension = .theme.json`
- README.md links
- Builder now reads scheme slug instead of always inferring based on
  scheme name
- Fix template slugify function to ensure it approximates unicode to
  ascii

### Updated

- `make install` now only installs if deps are missing

## [0.1.0] - 2024-03-08

### Added

- Initial release
- Support for `0.11.0` Tinted Theming builder specification
- Support for consuming the project as a library crate
- `sync` subcommand support to sync with latest Tinted Theming schemes
- `build` subcommand to trigger theme template build

[0.20.1]: https://github.com/tinted-theming/tinted-builder-rust/compare/v0.20.0...v0.20.1
[0.20.0]: https://github.com/tinted-theming/tinted-builder-rust/compare/v0.19.0...v0.20.0
[0.19.0]: https://github.com/tinted-theming/tinted-builder-rust/compare/v0.18.0...v0.19.0
[0.18.0]: https://github.com/tinted-theming/tinted-builder-rust/compare/v0.17.0...v0.18.0
[0.17.0]: https://github.com/tinted-theming/tinted-builder-rust/compare/v0.16.0...v0.17.0
[0.16.0]: https://github.com/tinted-theming/tinted-builder-rust/compare/v0.15.3...v0.16.0
[0.15.3]: https://github.com/tinted-theming/tinted-builder-rust/compare/v0.15.2...v0.15.3
[0.15.2]: https://github.com/tinted-theming/tinted-builder-rust/compare/v0.15.1...v0.15.2
[0.15.1]: https://github.com/tinted-theming/tinted-builder-rust/compare/v0.15.0...v0.15.1
[0.15.0]: https://github.com/tinted-theming/tinted-builder-rust/compare/v0.14.1...v0.15.0
[0.14.1]: https://github.com/tinted-theming/tinted-builder-rust/compare/v0.14.0...v0.14.1
[0.14.0]: https://github.com/tinted-theming/tinted-builder-rust/compare/v0.13.2...v0.14.0
[0.13.2]: https://github.com/tinted-theming/tinted-builder-rust/compare/v0.13.1...v0.13.2
[0.13.1]: https://github.com/tinted-theming/tinted-builder-rust/compare/v0.13.0...v0.13.1
[0.13.0]: https://github.com/tinted-theming/tinted-builder-rust/compare/v0.12.1...v0.13.0
[0.12.1]: https://github.com/tinted-theming/tinted-builder-rust/compare/v0.12.0...v0.12.1
[0.12.0]: https://github.com/tinted-theming/tinted-builder-rust/compare/v0.11.1...v0.12.0
[0.11.1]: https://github.com/tinted-theming/tinted-builder-rust/compare/v0.11.0...v0.11.1
[0.11.0]: https://github.com/tinted-theming/tinted-builder-rust/compare/v0.10.1...v0.11.0
[0.10.1]: https://github.com/tinted-theming/tinted-builder-rust/compare/v0.10.0...v0.10.1
[0.10.0]: https://github.com/tinted-theming/tinted-builder-rust/compare/v0.9.5...v0.10.0
[0.9.5]: https://github.com/tinted-theming/tinted-builder-rust/compare/v0.9.3...v0.9.5
[0.9.4]: https://github.com/tinted-theming/tinted-builder-rust/compare/v0.9.3...v0.9.4
[0.9.3]: https://github.com/tinted-theming/tinted-builder-rust/compare/v0.9.2...v0.9.3
[0.9.2]: https://github.com/tinted-theming/tinted-builder-rust/compare/v0.9.1...v0.9.2
[0.9.1]: https://github.com/tinted-theming/tinted-builder-rust/compare/v0.9.0...v0.9.1
[0.9.0]: https://github.com/tinted-theming/tinted-builder-rust/compare/v0.8.0...v0.9.0
[0.8.0]: https://github.com/tinted-theming/tinted-builder-rust/compare/v0.7.0...v0.8.0
[0.7.0]: https://github.com/tinted-theming/tinted-builder-rust/compare/v0.6.1...v0.7.0
[0.6.1]: https://github.com/tinted-theming/tinted-builder-rust/compare/v0.6.0...v0.6.1
[0.6.0]: https://github.com/tinted-theming/tinted-builder-rust/compare/v0.5.0...v0.6.0
[0.5.0]: https://github.com/tinted-theming/tinted-builder-rust/compare/v0.4.0...v0.5.0
[0.4.0]: https://github.com/tinted-theming/tinted-builder-rust/compare/v0.3.0...v0.4.0
[0.3.0]: https://github.com/tinted-theming/tinted-builder-rust/compare/v0.2.1...v0.3.0
[0.2.1]: https://github.com/tinted-theming/tinted-builder-rust/compare/v0.2.0...v0.2.1
[0.2.0]: https://github.com/tinted-theming/tinted-builder-rust/compare/v0.1.0...v0.2.0
[0.1.0]: https://github.com/tinted-theming/tinted-builder-rust/releases/tag/v0.1.0
