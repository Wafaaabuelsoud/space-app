import 'package:flutter/material.dart';

import 'package:space_app/home/home.dart';
import 'package:space_app/home/login.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: Login.routeName,
      routes: {
        Login.routeName: (context) => Login(),
        Home.routename: (context) => Home()
      },
    );
  }
}
