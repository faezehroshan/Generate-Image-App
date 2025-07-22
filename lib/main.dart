import 'package:fitboss/feature/prompt/prompt_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  // This widget is the root of your application.0
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
            appBarTheme: AppBarTheme(color: Colors.grey.shade900, elevation: 0),
            brightness: Brightness.dark,
            scaffoldBackgroundColor: Colors.grey.shade900),
        home: PromptScreen());
  }
}
