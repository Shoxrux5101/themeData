import 'package:flutter/material.dart';
class AppTheme {
  final lightTheme = ThemeData(
    scaffoldBackgroundColor: Colors.orange,
    fontFamily: "Poppins",
    appBarTheme: AppBarTheme(
      surfaceTintColor: Colors.transparent,
      color: Colors.transparent,
      iconTheme: IconThemeData(color: Colors.black),
      titleTextStyle: TextStyle(
        fontWeight: FontWeight.w600,
        fontSize: 36,
        color: Colors.black,
      ),
    ),
  );
  final darkTheme = ThemeData(
    scaffoldBackgroundColor: Colors.black,
    fontFamily: "Poppins",
    appBarTheme: AppBarTheme(
      surfaceTintColor: Colors.transparent,
      color: Colors.transparent,
      iconTheme: IconThemeData(color: Colors.orange),
      titleTextStyle: TextStyle(
        fontWeight: FontWeight.w500,
        fontSize: 36,
        color: Colors.orange,
      ),
    ),
  );
}
