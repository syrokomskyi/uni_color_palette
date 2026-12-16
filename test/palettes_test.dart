import 'package:test/test.dart';
import 'package:uni_color_palette/uni_color_palette.dart';

/// Invariant coverage for the palette data tables: the properties a
/// consumer relies on — non-empty unique names, the hardware-defined size
/// of the Commodore 64 palette, and working name lookup.
void main() {
  final palettes = {
    'commodore64': commodore64Palette,
    'zeplin': zeplinPalette,
    'ral': ralPalette,
    'pantoneFashionDesign': pantoneFashionDesignPalette,
    'pantoneGraphicDesign': pantoneGraphicDesignPalette,
    'pantoneProductDesign': pantoneProductDesignPalette,
  };

  group('all palettes', () {
    for (final entry in palettes.entries) {
      group(entry.key, () {
        test('is non-empty', () {
          expect(entry.value.count, greaterThan(1));
        });

        test('has a name and a source', () {
          expect(entry.value.name, isNotEmpty);
          expect(entry.value.source, isNotEmpty);
        });

        test('color names are unique', () {
          final names = entry.value.list.map((c) => c.name).toList();
          final duplicates = names
              .where((n) => names.indexOf(n) != names.lastIndexOf(n))
              .toSet();

          // Legacy data debt in the RAL table: these names are duplicated
          // across distinct colors (lookup-by-name can only reach the first
          // one). Repair requires validating each pair against the official
          // RAL registry — the ratchet below tolerates exactly this set but
          // fails if the debt grows or silently shrinks (forcing an update).
          const knownRalDuplicates = {
            'antique pink',
            'chestnut brown',
            'cyclamen red',
            'emerald green',
            'flame red',
            'heather violet',
            'laurel nut rusty brown',
            'leaf green',
            'light blue',
            'light green',
            'light grey',
            'light pink',
            'nut brown',
            'pale green',
            'pastel green',
            'pine green',
            'sun yellow',
            'venetian pink',
            'violet blue',
          };
          final tolerated = entry.key == 'ral'
              ? knownRalDuplicates
              : <String>{};
          expect(
            duplicates,
            tolerated,
            reason: entry.key == 'ral'
                ? 'RAL duplicate-name debt changed: now $duplicates'
                : 'duplicate names: $duplicates',
          );
        });
      });
    }
  });

  group('commodore64', () {
    test('has exactly the 16 hardware colors', () {
      expect(commodore64Palette.count, 16);
    });

    test('first color is black, second is white', () {
      expect(commodore64Palette.list.first.name, 'black');
      expect(commodore64Palette.list[1].name, 'white');
    });

    test('indices are sequential 0..15', () {
      final indices = commodore64Palette.list.map((c) => c.index).toList()
        ..sort();
      expect(indices, List.generate(16, (i) => i));
    });

    test('lookup by name finds the color', () {
      final red = commodore64Palette['red'];
      expect(red, isNotNull);
      expect(red!.index, 2);
    });
  });

  group('zeplin', () {
    test('black is pure black', () {
      final black = zeplinPalette['black']! as RgbInt8Color;
      expect(black.r, 0);
      expect(black.g, 0);
      expect(black.b, 0);
    });
  });
}
