import 'package:flutter/material.dart';

import '../models/exam.dart';
import '../utils/formatters.dart';

class ExamDetailScreen extends StatelessWidget {
  final Exam exam;

  const ExamDetailScreen({super.key, required this.exam});

  @override
  Widget build(BuildContext context) {
    final past = exam.isPast;
    final accent = past ? Colors.grey.shade600 : Colors.indigo;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Детали за испит'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            color: past ? Colors.grey.shade200 : Colors.indigo.shade50,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Icon(Icons.school, size: 40, color: accent),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      exam.subjectName,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: Icon(Icons.calendar_today, color: accent),
                  title: const Text('Датум'),
                  subtitle: Text(formatDate(exam.dateTime)),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.access_time, color: accent),
                  title: const Text('Време'),
                  subtitle: Text(formatTime(exam.dateTime)),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.meeting_room, color: accent),
                  title: const Text('Простории'),
                  subtitle: Text(exam.rooms.join(', ')),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: Icon(
                    past ? Icons.check_circle : Icons.event_available,
                    color: past ? Colors.grey : Colors.green,
                  ),
                  title: const Text('Статус'),
                  subtitle: Text(past ? 'Поминат' : 'Наскоро'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Card(
            color: past ? Colors.grey.shade300 : Colors.orange.shade100,
            child: ListTile(
              leading: Icon(
                Icons.hourglass_bottom,
                color: past ? Colors.grey : Colors.deepOrange,
                size: 32,
              ),
              title: const Text('Преостанато време'),
              subtitle: Text(
                formatTimeLeft(exam.dateTime),
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
