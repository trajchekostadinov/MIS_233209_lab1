import 'package:flutter/material.dart';

import '../data/exams_data.dart';
import '../models/exam.dart';


class ExamListScreen extends StatelessWidget{
  const ExamListScreen({super.key}); // constructor

  @override
  Widget build(BuildContext context) {
    final List<Exam> exams = [...examsData] // kopija od listata exams_data (Destrukturiranje object)
      ..sort((a, b) => a.dateTime.compareTo(b.dateTime)); // sortira vremenski po rastecki redosled 

    return Scaffold( // struktura na ekranot

      appBar: AppBar(
        title: const Text('Распоред за испити - 233209'),
      ),


      body: ListView.builder( // prikazuvanje lista na elementi
        itemCount: exams.length,
        itemBuilder: (context, index) {
          final exam = exams[index];
          return ListTile(
            title: Text(exam.subjectName),
            subtitle: Text(exam.dateTime.toString()),
          );
        },
      ),
    );
  }
}