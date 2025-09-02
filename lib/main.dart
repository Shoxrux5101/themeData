import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:test1/core/theme/theme.dart';
import 'package:test1/managers/theme_view_model.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => ThemeViewModel()),
      ],
      builder: (context, child) => MaterialApp(
        theme: AppTheme().lightTheme,
        darkTheme: AppTheme().darkTheme,
        themeMode: context.watch<ThemeViewModel>().mode,
        home: HomePage(),
      ),
    );
  }
}
