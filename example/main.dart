// ignore_for_file: avoid_print

import 'package:uni_color_palette/uni_color_palette.dart';

void main() {
  final palette = zeplinPalette;
  final color = palette['forrest green']! as RgbInt8Color;

  print('${palette.name}: ${palette.count} colors');
  print('forrest green #${color.rgbInt8StringIntHex}');
}
