import 'package:flutter/material.dart';
import 'home.dart';
// import 'loginForm.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // initialRoute: '/home',
      // routes: {'/login': (context) => InputField()},
      home: home(),
    );
  }
}
