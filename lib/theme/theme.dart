import 'package:flutter/material.dart';

var kColorScheme = ColorScheme.fromSeed(
  seedColor: Colors.blue,
  primary: Colors.blue.shade500,
  onPrimary: Colors.white,
  secondary: Colors.blue.shade200,
  onSecondary: Colors.black,
  surface: Colors.white,
  onSurface: Colors.black,
);

var kDarkTheme = ColorScheme.fromSeed(
  seedColor: Colors.blueGrey,
  brightness: Brightness.dark,
  primary: Colors.blueGrey.shade700,
  onPrimary: Colors.white,
  secondary: Colors.blueGrey.shade600,
  onSecondary: Colors.white,
  surface: Colors.grey.shade800,
  onSurface: Colors.white,
);

ThemeData lightTheme = ThemeData().copyWith(
  colorScheme: kColorScheme,
  appBarTheme: const AppBarTheme().copyWith(
    backgroundColor: kColorScheme.primary,
    foregroundColor: kColorScheme.onPrimary,
  ),
  cardTheme: const CardThemeData().copyWith(
    color: kColorScheme.secondary,
    margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: kColorScheme.primary,
      foregroundColor: kColorScheme.onPrimary,
    ),
  ),
  textTheme: ThemeData().textTheme.copyWith(
    titleLarge: TextStyle(
      fontSize: 18.0,
      fontWeight: FontWeight.bold,
      color: kColorScheme.onSurface,
    ),
    bodyMedium: TextStyle(color: kColorScheme.onSurface),
  ),
);

ThemeData darkTheme = ThemeData.dark().copyWith(
  colorScheme: kDarkTheme,
  appBarTheme: const AppBarTheme().copyWith(
    backgroundColor: kDarkTheme.primary,
    foregroundColor: kDarkTheme.onPrimary,
  ),
  cardTheme: const CardThemeData().copyWith(
    color: kDarkTheme.secondary,
    margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: kDarkTheme.primary,
      foregroundColor: kDarkTheme.onPrimary,
    ),
  ),
);
