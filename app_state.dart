import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class ExpenseItem {
  final String category;
  final String subType;
  final double amount;
  final String dateTime;

  ExpenseItem({
    required this.category,
    required this.subType,
    required this.amount,
    required this.dateTime,
  });

  Map<String, dynamic> toMap() {
    return {
      'category': category,
      'subType': subType,
      'amount': amount,
      'dateTime': dateTime,
    };
  }

  factory ExpenseItem.fromMap(Map<String, dynamic> map) {
    return ExpenseItem(
      category: map['category'] ?? '',
      subType: map['subType'] ?? '',
      amount: (map['amount'] ?? 0).toDouble(),
      dateTime: map['dateTime'] ?? '',
    );
  }
}

class NoteItem {
  final String title;
  final String body;
  final String dateTime;

  NoteItem({required this.title, required this.body, required this.dateTime});

  Map<String, dynamic> toMap() {
    return {'title': title, 'body': body, 'dateTime': dateTime};
  }

  factory NoteItem.fromMap(Map<String, dynamic> map) {
    return NoteItem(
      title: map['title'] ?? '',
      body: map['body'] ?? '',
      dateTime: map['dateTime'] ?? '',
    );
  }
}

class AppState {
  static const String weeklyKey = 'weekly_allowance';
  static const String dailyKey = 'daily_allowance';
  static const String monthlyKey = 'monthly_allowance';
  static const String selectedModeKey = 'selected_allowance_mode';
  static const String expensesKey = 'expenses_list';
  static const String notesKey = 'notes_list';

  static Future<void> saveAllowances({
    required double weekly,
    required double daily,
    required double monthly,
    required String selectedMode,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(weeklyKey, weekly);
    await prefs.setDouble(dailyKey, daily);
    await prefs.setDouble(monthlyKey, monthly);
    await prefs.setString(selectedModeKey, selectedMode);
  }

  static Future<Map<String, dynamic>> loadAllowances() async {
    final prefs = await SharedPreferences.getInstance();
    return {
      'weekly': prefs.getDouble(weeklyKey) ?? 0.0,
      'daily': prefs.getDouble(dailyKey) ?? 0.0,
      'monthly': prefs.getDouble(monthlyKey) ?? 0.0,
      'selectedMode': prefs.getString(selectedModeKey) ?? 'daily',
    };
  }

  static Future<double> getSelectedAllowanceAmount() async {
    final data = await loadAllowances();
    final String mode = data['selectedMode'] ?? 'daily';

    if (mode == 'weekly') return (data['weekly'] ?? 0).toDouble();
    if (mode == 'monthly') return (data['monthly'] ?? 0).toDouble();
    return (data['daily'] ?? 0).toDouble();
  }

  static Future<String> getSelectedMode() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(selectedModeKey) ?? 'daily';
  }

  static Future<void> saveExpenses(List<ExpenseItem> items) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(items.map((e) => e.toMap()).toList());
    await prefs.setString(expensesKey, encoded);
  }

  static Future<List<ExpenseItem>> loadExpenses() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(expensesKey);

    if (raw == null || raw.isEmpty) return [];

    final List<dynamic> decoded = jsonDecode(raw);
    return decoded
        .map((e) => ExpenseItem.fromMap(Map<String, dynamic>.from(e)))
        .toList();
  }

  static Future<void> addExpense(ExpenseItem item) async {
    final list = await loadExpenses();
    list.insert(0, item);
    await saveExpenses(list);
  }

  static Future<void> deleteExpenseAt(int index) async {
    final list = await loadExpenses();
    if (index >= 0 && index < list.length) {
      list.removeAt(index);
      await saveExpenses(list);
    }
  }

  static Future<void> saveNotes(List<NoteItem> items) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(items.map((e) => e.toMap()).toList());
    await prefs.setString(notesKey, encoded);
  }

  static Future<List<NoteItem>> loadNotes() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(notesKey);

    if (raw == null || raw.isEmpty) return [];

    final List<dynamic> decoded = jsonDecode(raw);
    return decoded
        .map((e) => NoteItem.fromMap(Map<String, dynamic>.from(e)))
        .toList();
  }

  static Future<void> addNote(NoteItem item) async {
    final list = await loadNotes();
    list.insert(0, item);
    await saveNotes(list);
  }

  static Future<void> deleteNoteAt(int index) async {
    final list = await loadNotes();
    if (index >= 0 && index < list.length) {
      list.removeAt(index);
      await saveNotes(list);
    }
  }

  static double getTotalSpent(List<ExpenseItem> items) {
    double total = 0;
    for (final item in items) {
      total += item.amount;
    }
    return total;
  }
}
