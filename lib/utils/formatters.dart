String _two(int n) => n.toString().padLeft(2, '0');

String formatDate(DateTime d) => '${_two(d.day)}.${_two(d.month)}.${d.year}';

String formatTime(DateTime d) => '${_two(d.hour)}:${_two(d.minute)}';

String formatTimeLeft(DateTime examDate, {DateTime? now}) {
  final diff = examDate.difference(now ?? DateTime.now());
  if (diff.isNegative) return 'Испитот е поминат';
  final days = diff.inDays;
  final hours = diff.inHours % 24;
  return '$days дена, $hours часа';
}
