import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:game_getx_flutter/screen/game_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Game GetX Flutter',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: GameScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
