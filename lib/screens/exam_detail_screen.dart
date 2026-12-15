import 'package:flutter/material.dart';

import '../models/exam.dart';

class ExamDetailScreen extends StatelessWidget {
  final Exam exam;

  const ExamDetailScreen({
    super.key,
    required this.exam,
  });

  String _two(int n) => n.toString().padLeft(2, '0');

  String get _formattedDate =>
      '${_two(exam.dateTime.day)}.${_two(exam.dateTime.month)}.${exam.dateTime.year}';

  String get _formattedTime =>
      '${_two(exam.dateTime.hour)}:${_two(exam.dateTime.minute)}';

  String get _remainingTime {
    final Duration diff = exam.dateTime.difference(DateTime.now());

    if (diff.isNegative) {
      return 'The exam has already taken place';
    }

    final int days = diff.inDays;
    final int hours = diff.inHours.remainder(24);
    return '$days дена, $hours часа';
  }

    @override
Widget build(BuildContext context) {
  final bool isPast = exam.isPast;
  final Color accent = isPast ? Colors.red.shade400 : Colors.green.shade600;

  return Scaffold(
    appBar: AppBar(
      title: const Text('Детали за испит'),
    ),
    body: Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 600),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                exam.subjectName,
                style: Theme.of(context)
                    .textTheme
                    .headlineSmall
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              _InfoRow(
                icon: Icons.calendar_today,
                label: 'Датум',
                value: _formattedDate,
                color: accent,
              ),
              _InfoRow(
                icon: Icons.access_time,
                label: 'Време',
                value: _formattedTime,
                color: accent,
              ),
              _InfoRow(
                icon: Icons.location_on,
                label: 'Простории',
                value: exam.rooms.join(', '),
                color: accent,
              ),
              const SizedBox(height: 24),
              Card(
                color: accent.withOpacity(0.12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: BorderSide(color: accent),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Icon(Icons.hourglass_bottom, color: accent, size: 32),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Преостанато време',
                              style: TextStyle(fontWeight: FontWeight.w600),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              _remainingTime,
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: accent,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color),
          const SizedBox(width: 12),
          Text(
            '$label: ',
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
          ),
          Expanded(
            child: Text(value, style: const TextStyle(fontSize: 16)),
          ),
        ],
      ),
    );
  }
}