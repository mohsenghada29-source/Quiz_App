import 'package:flutter/material.dart';
import 'package:flutter14/routes/app_routes.dart';
import 'package:flutter14/screens/category_screen.dart';
import 'package:flutter14/screens/task_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.categoryScreen,
     routes: {
      AppRoutes.categoryScreen:(context)=>CategoryScreen(),
      AppRoutes.taskScreen:(context)=>TaskScreen()     },);
  }
}
