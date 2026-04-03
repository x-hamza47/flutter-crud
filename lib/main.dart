import 'package:crud_practice/routes/app_routes.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Crud Practice",
      theme: ThemeData(
        primaryColor: Colors.blue.shade800,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue.shade800),
      ),
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.addUser,
      routes: AppRoutes.routes,
    );
  }
}
