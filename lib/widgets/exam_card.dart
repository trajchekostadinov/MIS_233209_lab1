import 'package:flutter/material.dart';

import '../models/exam.dart';

class ExamCard extends StatelessWidget {
  final Exam exam;
  final VoidCallback? onTap;

  const ExamCard({
    super.key,
    required this.exam,
    this.onTap,
  });

  String _two(int n) => n.toString().padLeft(2, '0');

  String get _formattedDate =>
      '${_two(exam.dateTime.day)}.${_two(exam.dateTime.month)}.${exam.dateTime.year}';

  String get _formattedTime =>
      '${_two(exam.dateTime.hour)}:${_two(exam.dateTime.minute)}';

  @override
  Widget build(BuildContext context) {
    final bool isPast = exam.isPast;
    final Color accent = isPast ? Colors.red.shade400 : Colors.green.shade600;
    final Color background =
        isPast ? Colors.red.shade50 : Colors.green.shade50;

    return Card(
      color: background,
      elevation: 2,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: accent, width: 1.2),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                isPast ? Icons.check_circle : Icons.event_note,
                color: accent,
                size: 32,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      exam.subjectName,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(Icons.calendar_today, size: 16, color: accent),
                        const SizedBox(width: 6),
                        Text(_formattedDate),
                        const SizedBox(width: 16),
                        Icon(Icons.access_time, size: 16, color: accent),
                        const SizedBox(width: 6),
                        Text(_formattedTime),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.location_on, size: 16, color: accent),
                        const SizedBox(width: 6),
                        Expanded(child: Text(exam.rooms.join(', '))),
                      ],
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right, color: accent),
            ],
          ),
        ),
      ),
    );
  }
}