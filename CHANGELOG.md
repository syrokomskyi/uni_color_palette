# Changelog

All notable changes to this project are documented here. Entries are grouped by type; repetitive documentation, CI, and dependency-only maintenance is summarized.

## Unreleased

## 1.1.1

### Changed

- Rebuilt the README and supporting documentation through `dart_flutter_fresher` according to the Warpgogol documentation standard, including palette provenance, duplicate-name and licensing boundaries, a capability inventory, and package-specific agent prompts.
- Corrected the pubspec description around the actual RGB palette-data scope.
- Made the root example concise and deterministic: Zeplin palette count plus one exact named-color lookup.

## 1.1.0

### Changed

- Raised the minimum Dart SDK constraint to `>=3.14.0 <4.0.0` for the current runtime dependency line.
- Updated runtime dependency constraints to the maximum resolvable line: `material_ui` `^1.14.0`.
- Updated fleet-internal dependency constraints to the new published line: `uni_color_model` `^1.1.0`.
- Updated development dependency constraints: `test` `^1.34.0`.

## 1.0.0

### Changed

- Advanced the package to the 1.x stabilization baseline as part of the fleet-wide major version reset.
- Mechanically advanced the example artifacts to 1.0.0 as part of the same fleet-wide reset.
- Narrowed the `uni_color_model` constraint to the 1.x stabilization line for publication because the dependency API is re-exported.
- Corrected repository and documentation links to the current GitHub namespace and `warpgogol.com` publisher.
- Corrected the fleet-internal dependency constraint form so package resolution reads it as a version constraint rather than a nested empty mapping.

### CI/Infra

- Deleted the vacuous palette placeholder test; palette machinery coverage lives in `uni_color_model`.
- Removed dead `dart_code_metrics` plugin configuration from example analysis options.

## 0.2.1

### CI/Infra

- Fixed the CI build.

## 0.2.0

### Added

- Added name, license, and source metadata to palettes.
- Included raw palette data in `tool/data`.
- Added and extended examples, including `all_colors` and `all_palettes`.

### Changed

- Optimized palette representations and refactored after `uni_color_model` changes.

### Docs

- Documented palettes, colors, screenshots, dependencies, cover art, and project TODOs in README.

## 0.1.0

### Added

- Initial release.
