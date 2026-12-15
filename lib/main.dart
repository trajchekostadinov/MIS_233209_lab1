import 'package:flutter/material.dart';

import 'screens/exam_list_screen.dart';

void main() {
  runApp(const ExamScheduleApp());
}

class ExamScheduleApp extends StatelessWidget {
  const ExamScheduleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Распоред за испити',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 255, 0, 0)),
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.orange.shade50,
         appBarTheme: AppBarTheme(
          backgroundColor: Colors.orange.shade50,
          foregroundColor: Colors.black87,
          scrolledUnderElevation: 0,
        ),
      ),
      home: const ExamListScreen(),
    );
  }
}