import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ThemeViewModel extends ChangeNotifier {
  ThemeMode mode = ThemeMode.light;

  void toggleTheme() {
    if (mode == ThemeMode.light) {
      mode = ThemeMode.dark;
    } else {
      mode = ThemeMode.light;
    }
    notifyListeners();
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.arrow_back),
        centerTitle: true,
        title: Text(
          'HomePage',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 24,
          ),
        ),
        actions: [
          Icon(Icons.notifications),
          SizedBox(
            width: 10,
          ),
          Icon(Icons.search),
          SizedBox(
            width: 20,
          ),
        ],
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            spacing: 20,
            children: List.generate(60, (index) => Text(
              "Item $index",
              style: TextStyle(
                color: context.watch<ThemeViewModel>().mode == ThemeMode.light
                    ? Colors.black
                    : Colors.orange,
              ),
            ),
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
          backgroundColor: context.watch<ThemeViewModel>().mode == ThemeMode.light
              ? Colors.black
              : Colors.orange,
        onPressed: () {context.read<ThemeViewModel>().toggleTheme();},
        child: Icon(
          context.watch<ThemeViewModel>().mode == ThemeMode.light
              ? Icons.sunny
              : Icons.nightlight_outlined,
          color: context.watch<ThemeViewModel>().mode == ThemeMode.light
              ? Colors.orange
              : Colors.black,
        ),
      ),
    );
  }
}
