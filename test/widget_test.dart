import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:exam_schedule/widgets/exam_card.dart';
import 'package:exam_schedule/widgets/exam_count_badge.dart';

import 'package:exam_schedule/main.dart';
import 'package:exam_schedule/utils/formatters.dart';

void main() {
  test('time left is formatted as "X дена, Y часа"', () {
    final now = DateTime(2026, 12, 15, 10, 0);
    expect(
      formatTimeLeft(DateTime(2026, 12, 20, 15, 30), now: now),
      '5 дена, 5 часа',
    );
    expect(
      formatTimeLeft(DateTime(2026, 12, 1), now: now),
      'Испитот е поминат',
    );
  });

  testWidgets('list shows title and total badge', (tester) async {
    await tester.pumpWidget(const ExamScheduleApp());
    expect(find.textContaining('Распоред за испити - '), findsOneWidget);
    expect(find.text('Вкупно испити: 11'), findsOneWidget);
  });

  testWidgets('badge stays small at the bottom and cards are visible', (
    tester,
  ) async {
    await tester.pumpWidget(const ExamScheduleApp());
    final badgeBar = tester.getRect(find.byType(ExamCountBadge));
    final screen = tester.getRect(find.byType(Scaffold));
    expect(badgeBar.height, lessThan(100));
    expect(badgeBar.bottom, screen.bottom);
    expect(find.text('Компјутерски мрежи и безбедност'), findsOneWidget);
    expect(find.byType(ExamCard), findsWidgets);
  });
}
