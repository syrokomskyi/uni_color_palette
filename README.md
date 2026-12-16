[warpgogol®](https://warpgogol.com) ![](https://raw.githubusercontent.com/syrokomskyi/uni_color_palette/master/images/warpgogol-mark.png) open engineering

Use curated named color palettes — Zeplin, Commodore 64, RAL, and Pantone-derived tables — as typed `UniColor` values with source and license metadata in pure Dart.
Built-in palettes currently expose RGB int8 data. Brand-derived palette data is not automatically cleared for redistribution; review the `license` and `source` metadata before shipping it.

API fingerprint:

```dart
final color = zeplinPalette['forrest green']! as RgbInt8Color;
print(color.rgbInt8StringIntHex);
```

```text
154406
```

[![Pub version](https://img.shields.io/pub/v/uni_color_palette.svg)](https://pub.dev/packages/uni_color_palette)
[![CI](https://github.com/syrokomskyi/uni_color_palette/actions/workflows/dart-ci.yml/badge.svg)](https://github.com/syrokomskyi/uni_color_palette/actions/workflows/dart-ci.yml)
[![Pub points](https://img.shields.io/pub/points/uni_color_palette)](https://pub.dev/packages/uni_color_palette/score)

[pub.dev](https://pub.dev/packages/uni_color_palette) | [API reference](https://pub.dev/documentation/uni_color_palette/latest/) | [Repository](https://github.com/syrokomskyi/uni_color_palette) | [License](https://github.com/syrokomskyi/uni_color_palette/blob/master/LICENSE)

## Quick start

### For coding agents

Copy a task into your coding agent.

**Integrate the package:**

```text
Add the Dart package `uni_color_palette` to this project.

Inspect the installed package version and public API. Use `package:uni_color_palette/uni_color_palette.dart` built-in palette constants and typed `UniColor` values instead of copying palette tables into application code. Preserve provenance metadata, respect palette license constraints, and handle missing color names deliberately. Add a minimal working example and relevant tests.

Run static analysis and tests. Report the package version, changed files, and verification results.
```

**Inspect a curated palette before importing design colors:**

```text
Build a small palette inspection command with `uni_color_palette` in a Dart application.

Print the palette name, color count, source metadata, and a short sorted sample of color names for a selected built-in palette. Inspect the installed package version and public API before changing code. Preserve existing behavior, handle missing names deliberately, and make any required project changes. Keep the implementation self-contained, add or update a minimal working example and relevant tests, then run static analysis and tests. Report the package version, changed files, and verification results.
```

### Deterministic setup

Install the package:

```sh
dart pub add uni_color_palette
```

Import it:

```dart
import 'package:uni_color_palette/uni_color_palette.dart';
```

Look up one color in the Zeplin palette:

```dart
final palette = zeplinPalette;
final color = palette['forrest green']! as RgbInt8Color;
print('${palette.name}: ${palette.count} colors');
print('forrest green #${color.rgbInt8StringIntHex}');
```

```text
Zeplin: 949 colors
forrest green #154406
```

## Capability map

The package is a data package built on `uni_color_model`. Its public surface is a small set of package-provided palette constants plus the re-exported palette/color model API.

| Member | Kind | Description |
| --- | --- | --- |
| `zeplinPalette` | palette constant | Zeplin color names and RGB int8 values with source metadata. |
| `commodore64Palette` | palette constant | The 16 hardware colors with stable indexes `0..15`. |
| `ralPalette` | palette constant | RAL color table with multilingual names where present and source/license metadata. |
| `pantoneFashionDesignPalette` | palette constant | Pantone fashion-design color table with source/license metadata. |
| `pantoneGraphicDesignPalette` | palette constant | Pantone graphic-design color table with source/license metadata. |
| `pantoneProductDesignPalette` | palette constant | Pantone product-design color table with source/license metadata. |
| `UniPalette` | re-exported class | Palette container with `count`, `list`, `name`, `license`, `source`, and lookup by color name. |
| `RgbInt8Color` / `UniColor` | re-exported classes | Typed RGB color values and metadata from `uni_color_model`. |

The package does not perform nearest-color search or color-space conversion; use `uni_color_name` or `uni_color_model` for those operations.

## Usage

The examples assume the import:

```dart
import 'package:uni_color_palette/uni_color_palette.dart';
```

### Look up a color by name

```dart
final color = zeplinPalette['forrest green'];
print(color?.rgbInt8StringIntHex);
```

```text
154406
```

Name lookup returns `null` when the palette does not contain the requested exact name.

### Inspect palette metadata

```dart
print(ralPalette.name);
print(ralPalette.source);
print(ralPalette.license);
```

Every built-in palette carries metadata intended to keep provenance visible. Treat that metadata as part of the data contract.

### Iterate colors

```dart
final names = commodore64Palette.list.map((color) => color.name).join(', ');
print(names);
```

```text
black, white, red, cyan, purple, green, blue, yellow, orange, brown, light red, dark-gray, mid-gray, light green, light blue, light-gray
```

### Use indexed Commodore 64 colors

```dart
final red = commodore64Palette['red']!;
print(red.index);
```

```text
2
```

## Contracts and limitations

The package is pure Dart and offline: all built-in palette data ships with the package.

Built-in palettes are RGB int8 data. They do not provide CMYK, HSL, perceptual distance, or color-space conversion behavior.

Most palette names are unique, but the legacy RAL table contains documented duplicate names across distinct colors. Lookup by such a name can only return the first entry; use positional iteration or RGB values when the distinction matters.

PANTONE® trademarks belong to Pantone LLC, and RAL® trademarks belong to the respective RAL entities. The package records source and license metadata, but the consumer remains responsible for deciding whether a particular redistribution or product use is permitted.

Large embedded tables increase package size and compilation input. Import this package only when the palette data itself is required.

## Verification

CI runs on Dart stable on Ubuntu. The workflow checks formatting, runs static analysis, and executes unit tests.

The workflow does not measure coverage, test the lower Dart SDK bound, or run matrix builds across operating systems.

See [Dart CI](https://github.com/syrokomskyi/uni_color_palette/actions/workflows/dart-ci.yml) and the [test suite](https://github.com/syrokomskyi/uni_color_palette/tree/master/test).

## Contributing

Read [CONTRIBUTING.md](https://github.com/syrokomskyi/uni_color_palette/blob/master/CONTRIBUTING.md) before opening a pull request. Use [GitHub issues](https://github.com/syrokomskyi/uni_color_palette/issues) for bug reports and feature proposals.

## Acknowledgements

Palette source and license metadata is preserved in each `UniPalette` instance.

PANTONE® and related trademarks are the property of Pantone LLC, a division of X-Rite. RAL® and related trademarks are the property of RAL gGmbH or RAL Deutsches Institut für Gütesicherung und Kennzeichnung e. V. Zeplin palette data records its upstream source in the palette metadata.

## License and attribution

This package is distributed under the [MIT License](https://github.com/syrokomskyi/uni_color_palette/blob/master/LICENSE).

Originally created by Andrii Syrokomskyi.
Maintained by Warpgogol as part of Warpgogol Open Engineering.

Maintained using [fresher](https://github.com/syrokomskyi/fresher).

**Small tools. Serious engineering.**

Read the source. Run the tests. Decide for yourself.

[warpgogol®](https://warpgogol.com) ![](https://raw.githubusercontent.com/syrokomskyi/uni_color_palette/master/images/warpgogol-mark.png) open engineering
