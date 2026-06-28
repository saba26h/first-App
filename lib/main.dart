import 'package:app_new/files/homePage.dart';
import 'package:app_new/files/page1.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/h',
      routes: {
        '/h': (context) => HomePage(),
        '/p1': (context) => Page1(),
      },
    );
  }
}
