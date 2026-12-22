import 'package:flutter_test/flutter_test.dart';
import 'package:roznama_companion/models/journal_entry.dart';

void main() {
  test('JournalEntry serialization test', () {
    final now = DateTime.now();
    final entry = JournalEntry(
      id: '123',
      title: 'Test Title',
      content: 'Test Content',
      date: now,
      mood: '🌟',
      tags: ['Flutter', 'Test'],
    );

    final map = entry.toMap();
    final reconstructed = JournalEntry.fromMap(map);

    expect(reconstructed.id, '123');
    expect(reconstructed.title, 'Test Title');
    expect(reconstructed.content, 'Test Content');
    expect(reconstructed.mood, '🌟');
    expect(reconstructed.tags, ['Flutter', 'Test']);
  });
}
