import 'package:flutter/material.dart';

import '../data/exams_data.dart';
import '../models/exam.dart';
import '../widgets/exam_card.dart';
import '../widgets/exam_count_badge.dart';
import 'exam_detail_screen.dart';

const String indexNumber = '231207';

class ExamListScreen extends StatelessWidget {
  const ExamListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Exam> sorted = [...exams]
      ..sort((a, b) => a.dateTime.compareTo(b.dateTime));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Распоред за испити - $indexNumber'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.only(top: 8, bottom: 8),
        itemCount: sorted.length,
        itemBuilder: (context, i) {
          final exam = sorted[i];
          return ExamCard(
            exam: exam,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => ExamDetailScreen(exam: exam)),
            ),
          );
        },
      ),
      bottomNavigationBar: ExamCountBadge(count: sorted.length),
    );
  }
}
