class Task {
  final String id;
  final String text;
  bool isCompleted;
  final DateTime date;

  Task({
    required this.id,
    required this.text,
    this.isCompleted = false,
    required this.date,
  });
}
