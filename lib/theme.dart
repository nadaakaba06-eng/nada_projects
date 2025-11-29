import 'package:flutter/material.dart';

const Color kDarkBlue = Color(0xFF293B4D);
const Color kLightBlue = Color(0xFF2F4F6E);
const Color kGold = Color(0xFFFFF1D4);
const Color kRed = Color(0xFFE40330);

ThemeData buildRouteTheme() {
  return ThemeData(
    scaffoldBackgroundColor: kDarkBlue,
    primaryColor: kDarkBlue,
    useMaterial3: false,
    textTheme: const TextTheme(
      bodyMedium: TextStyle(
        color: kGold,
        fontSize: 16,
      ),
    ),
  );
}
