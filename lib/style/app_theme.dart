import 'package:flutter/material.dart';

class AppTheme {
  // Brand Colors
  static const Color _seedColor = Color(0xFFE11D48); // Rose / Crimson
  
  // Light Theme Colors
  static const Color _lightSurface = Color(0xFFFFFFFF);
  static const Color _lightBackground = Color(0xFFF4F4F5); // Zinc 100
  static const Color _lightPrimary = Color(0xFFE11D48);
  
  // Dark Theme Colors
  static const Color _darkSurface = Color(0xFF18181B); // Zinc 900
  static const Color _darkBackground = Color(0xFF09090B); // Zinc 950
  static const Color _darkPrimary = Color(0xFFF43F5E); // Rose 400

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: _seedColor,
        primary: _lightPrimary,
        brightness: Brightness.light,
        surface: _lightSurface,
        onSurface: const Color(0xFF09090B),
        onSurfaceVariant: const Color(0xFF52525B),
      ),
      scaffoldBackgroundColor: _lightBackground,
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        backgroundColor: _lightBackground,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: TextStyle(
          color: Color(0xFF09090B),
          fontSize: 22,
          fontWeight: FontWeight.w800,
          letterSpacing: 0.0,
        ),
      ),
      cardTheme: const CardThemeData(
        color: _lightSurface,
        elevation: 2,
        shadowColor: Color(0x1A000000),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(8)),
          side: BorderSide(
            color: Color(0xFFE4E4E7),
            width: 1,
          ),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(double.infinity, 54),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: _lightSurface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Color(0xFFD4D4D8)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Color(0xFFD4D4D8)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: _lightPrimary, width: 2),
        ),
        labelStyle: const TextStyle(color: _lightPrimary),
        prefixIconColor: _lightPrimary,
      ),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: _seedColor,
        primary: _darkPrimary,
        brightness: Brightness.dark,
        surface: _darkSurface,
        onSurface: const Color(0xFFFAFAFA),
        onSurfaceVariant: const Color(0xFFA1A1AA),
      ),
      scaffoldBackgroundColor: _darkBackground,
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        backgroundColor: _darkBackground,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: TextStyle(
          color: Color(0xFFFAFAFA),
          fontSize: 22,
          fontWeight: FontWeight.w800,
          letterSpacing: 0.0,
        ),
      ),
      cardTheme: const CardThemeData(
        color: _darkSurface,
        elevation: 2,
        shadowColor: Color(0x33000000),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(8)),
          side: BorderSide(
            color: Color(0xFF27272A),
            width: 1,
          ),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(double.infinity, 54),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: _darkSurface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Color(0xFF27272A)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Color(0xFF27272A)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: _darkPrimary, width: 2),
        ),
        labelStyle: const TextStyle(color: _darkPrimary),
        prefixIconColor: _darkPrimary,
      ),
    );
  }
}