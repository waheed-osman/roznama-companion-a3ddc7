import 'dart:convert';

class ReminderItem {
  final String id;
  final String title;
  final String note;
  final DateTime dateTime;
  final bool isCompleted;

  ReminderItem({
    required this.id,
    required this.title,
    required this.note,
    required this.dateTime,
    required this.isCompleted,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'note': note,
      'dateTime': dateTime.toIso8601String(),
      'isCompleted': isCompleted,
    };
  }

  factory ReminderItem.fromMap(Map<String, dynamic> map) {
    return ReminderItem(
      id: map['id'] ?? '',
      title: map['title'] ?? '',
      note: map['note'] ?? '',
      dateTime: DateTime.parse(map['dateTime'] ?? DateTime.now().toIso8601String()),
      isCompleted: map['isCompleted'] ?? false,
    );
  }

  String toJson() => json.encode(toMap());
  factory ReminderItem.fromJson(String source) => ReminderItem.fromMap(json.decode(source));
}
