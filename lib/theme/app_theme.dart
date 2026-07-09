import 'package:flutter/material.dart';

class AppColors {
  static const bg = Color(0xFFFFF8E7);       // warm cream background
  static const primary = Color(0xFFFF6B6B);  // playful coral
  static const secondary = Color(0xFF4ECDC4); // teal
  static const accent = Color(0xFFFFD93D);   // sunny yellow
  static const purple = Color(0xFFA78BFA);
  static const textDark = Color(0xFF2D2D2D);
}

ThemeData buildAppTheme() {
  return ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: AppColors.bg,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      brightness: Brightness.light,
    ),
    textTheme: const TextTheme(
      bodyLarge: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
    ),
  );
}