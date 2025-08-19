import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

enum ThemeStyle { classic, glow }

final themeStyleProvider = StateProvider<ThemeStyle>((ref) => ThemeStyle.glow);

ThemeData themeFor(ThemeStyle style) {
  switch (style) {
    case ThemeStyle.glow:
      return ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        colorSchemeSeed: Colors.indigo,
        scaffoldBackgroundColor: Colors.transparent,
        // Use CardThemeData which matches newer Flutter versions
        cardTheme: const CardThemeData(
          elevation: 8,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(24))),
        ),
      );
    case ThemeStyle.classic:
    default:
      return ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo,
        brightness: Brightness.light,
        cardTheme: const CardThemeData(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(16)),
          ),
        ),
      );
  }
}
