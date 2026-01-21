
//import 'package:flants_app/pages/homepage.dart';
import 'package:flants_app/pages/loginpage.dart';
import 'package:flants_app/pages/splashscreenpage.dart';

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
     
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: Login()
      //const Splashscreenpage(),
    );
  }
}
