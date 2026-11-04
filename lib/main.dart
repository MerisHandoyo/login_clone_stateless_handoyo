import 'package:coba_flutter/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      //home: CalculatorPage(),
      //home: loginClonePage(),
      title: "My Learning App",
      initialRoute: Routes.login_clone, // untuk dijalankan pertama kali
      getPages: Routes.myPages,
      );
  }
}

