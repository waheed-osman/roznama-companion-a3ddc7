import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';
import '../models/journal_entry.dart';
import '../models/scanner_item.dart';
import '../models/reminder_item.dart';

class AppProvider with ChangeNotifier {
  List<JournalEntry> _journals = [];
  List<ScannerItem> _scans = [];
  List<ReminderItem> _reminders = [];
  bool _isLoading = false;
  bool _biometricEnabled = false;
  bool _isUnlocked = true;

  List<JournalEntry> get journals => _journals;
  List<ScannerItem> get scans => _scans;
  List<ReminderItem> get reminders => _reminders;
  bool get isLoading => _isLoading;
  bool get biometricEnabled => _biometricEnabled;
  bool get isUnlocked => _isUnlocked;

  AppProvider() {
    loadData();
  }

  Future<void> loadData() async {
    _isLoading = true;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      
      // Load Journals
      final journalStrings = prefs.getStringList('journals') ?? [];
      _journals = journalStrings.map((s) => JournalEntry.fromJson(s)).toList();
      if (_journals.isEmpty) {
        _journals = [
          JournalEntry(
            id: const Uuid().v4(),
            title: 'Welcome to Roznama Companion',
            content: 'Today is a wonderful start. Keep track of your daily notes, scan codes instantly, and stay on top of all reminders.',
            date: DateTime.now(),
            mood: '🌟',
            tags: ['Welcome', 'Notes'],
          )
        ];
      }

      // Load Scans
      final scanStrings = prefs.getStringList('scans') ?? [];
      _scans = scanStrings.map((s) => ScannerItem.fromJson(s)).toList();

      // Load Reminders
      final reminderStrings = prefs.getStringList('reminders') ?? [];
      _reminders = reminderStrings.map((s) => ReminderItem.fromJson(s)).toList();
      if (_reminders.isEmpty) {
        _reminders = [
          ReminderItem(
            id: const Uuid().v4(),
            title: 'Morning stretch & water',
            note: 'Drink a full glass of water and stretch for 5 minutes.',
            dateTime: DateTime.now().add(const Duration(hours: 2)),
            isCompleted: false,
          )
        ];
      }

      _biometricEnabled = prefs.getBool('biometric') ?? false;
      if (_biometricEnabled) {
        _isUnlocked = false;
      }
    } catch (e) {
      debugPrint('Error loading data: $e');
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> saveData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('journals', _journals.map((j) => j.toJson()).toList());
    await prefs.setStringList('scans', _scans.map((s) => s.toJson()).toList());
    await prefs.setStringList('reminders', _reminders.map((r) => r.toJson()).toList());
    await prefs.setBool('biometric', _biometricEnabled);
  }

  // Journal Actions
  Future<void> addJournal(String title, String content, String mood, List<String> tags) async {
    final entry = JournalEntry(
      id: const Uuid().v4(),
      title: title,
      content: content,
      date: DateTime.now(),
      mood: mood,
      tags: tags,
    );
    _journals.insert(0, entry);
    notifyListeners();
    await saveData();
  }

  Future<void> deleteJournal(String id) async {
    _journals.removeWhere((j) => j.id == id);
    notifyListeners();
    await saveData();
  }

  // Scanner Actions
  Future<void> addScan(String codeText, String scanType) async {
    final item = ScannerItem(
      id: const Uuid().v4(),
      codeText: codeText,
      scanType: scanType,
      scannedAt: DateTime.now(),
    );
    _scans.insert(0, item);
    notifyListeners();
    await saveData();
  }

  Future<void> deleteScan(String id) async {
    _scans.removeWhere((s) => s.id == id);
    notifyListeners();
    await saveData();
  }

  // Reminder Actions
  Future<void> addReminder(String title, String note, DateTime dateTime) async {
    final reminder = ReminderItem(
      id: const Uuid().v4(),
      title: title,
      note: note,
      dateTime: dateTime,
      isCompleted: false,
    );
    _reminders.add(reminder);
    notifyListeners();
    await saveData();
  }

  Future<void> toggleReminder(String id) async {
    final index = _reminders.indexWhere((r) => r.id == id);
    if (index != -1) {
      final r = _reminders[index];
      _reminders[index] = ReminderItem(
        id: r.id,
        title: r.title,
        note: r.note,
        dateTime: r.dateTime,
        isCompleted: !r.isCompleted,
      );
      notifyListeners();
      await saveData();
    }
  }

  Future<void> deleteReminder(String id) async {
    _reminders.removeWhere((r) => r.id == id);
    notifyListeners();
    await saveData();
  }

  // Security / Settings
  void toggleBiometric(bool value) {
    _biometricEnabled = value;
    saveData();
    notifyListeners();
  }

  void unlockApp() {
    _isUnlocked = true;
    notifyListeners();
  }
}
