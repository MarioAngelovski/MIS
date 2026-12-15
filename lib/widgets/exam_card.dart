import 'package:flutter/material.dart';

import '../models/exam.dart';
import '../utils/formatters.dart';

class ExamCard extends StatelessWidget {
  final Exam exam;
  final VoidCallback onTap;

  const ExamCard({super.key, required this.exam, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final past = exam.isPast;
    final accent = past ? Colors.grey.shade600 : Colors.indigo;
    final background = past ? Colors.grey.shade200 : Colors.indigo.shade50;

    return Card(
      color: background,
      elevation: past ? 0 : 3,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: accent.withValues(alpha: 0.4)),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.school, color: accent),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      exam.subjectName,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: past ? Colors.grey.shade700 : Colors.black87,
                      ),
                    ),
                  ),
                  Chip(
                    label: Text(past ? 'Поминат' : 'Наскоро'),
                    labelStyle: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                    ),
                    backgroundColor: past ? Colors.grey : Colors.green,
                    visualDensity: VisualDensity.compact,
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Icon(Icons.calendar_today, size: 18, color: accent),
                  const SizedBox(width: 6),
                  Text(formatDate(exam.dateTime)),
                  const SizedBox(width: 20),
                  Icon(Icons.access_time, size: 18, color: accent),
                  const SizedBox(width: 6),
                  Text(formatTime(exam.dateTime)),
                ],
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  Icon(Icons.meeting_room, size: 18, color: accent),
                  const SizedBox(width: 6),
                  Expanded(child: Text(exam.rooms.join(', '))),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
