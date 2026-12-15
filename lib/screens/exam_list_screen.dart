import 'package:flutter/material.dart';

import '../data/exams_data.dart';
import '../models/exam.dart';
import '../widgets/exam_card.dart';
import '../widgets/exam_count_badge.dart';
import 'exam_detail_screen.dart';

class ExamListScreen extends StatelessWidget {
  const ExamListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Exam> exams = [...examsData]
      ..sort((a, b) => a.dateTime.compareTo(b.dateTime));

    return Scaffold(
     appBar: AppBar(
      title: const FittedBox(
      fit: BoxFit.scaleDown,
      child: Text('Распоред за испити - 233209'),
  ),
),
     body: Center(
  child: ConstrainedBox(
    constraints: const BoxConstraints(maxWidth: 600),
    child: ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 6),
      itemCount: exams.length,
      itemBuilder: (context, index) {
        final exam = exams[index];
        return ExamCard(
          exam: exam,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => ExamDetailScreen(exam: exam),
              ),
            );
          },
        );
      },
    ),
  ),
),
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ExamCountBadge(count: exams.length),
        ],
      ),
    );
  }
}