import 'package:uuid/uuid.dart';

class Habit {
  final String id;
  final String name;
  final String description;
  final int colorValue;
  final String icon;
  final DateTime createdAt;
  final Map<String, bool> completions; // Map of date string to completion status
  final int targetDays; // Target days per week (1-7)

  Habit({
    String? id,
    required this.name,
    this.description = '',
    required this.colorValue,
    required this.icon,
    DateTime? createdAt,
    Map<String, bool>? completions,
    this.targetDays = 7,
  })  : id = id ?? const Uuid().v4(),
        createdAt = createdAt ?? DateTime.now(),
        completions = completions ?? {};

  // Convert to JSON for storage
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'colorValue': colorValue,
      'icon': icon,
      'createdAt': createdAt.toIso8601String(),
      'completions': completions,
      'targetDays': targetDays,
    };
  }

  // Create from JSON
  factory Habit.fromJson(Map<String, dynamic> json) {
    return Habit(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String? ?? '',
      colorValue: json['colorValue'] as int,
      icon: json['icon'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      completions: Map<String, bool>.from(
        (json['completions'] as Map?)?.map(
              (key, value) => MapEntry(key.toString(), value as bool),
            ) ??
            {},
      ),
      targetDays: json['targetDays'] as int? ?? 7,
    );
  }

  // Create a copy with updated fields
  Habit copyWith({
    String? name,
    String? description,
    int? colorValue,
    String? icon,
    Map<String, bool>? completions,
    int? targetDays,
  }) {
    return Habit(
      id: id,
      name: name ?? this.name,
      description: description ?? this.description,
      colorValue: colorValue ?? this.colorValue,
      icon: icon ?? this.icon,
      createdAt: createdAt,
      completions: completions ?? this.completions,
      targetDays: targetDays ?? this.targetDays,
    );
  }

  // Get completion status for a specific date
  bool isCompletedForDate(DateTime date) {
    final dateKey = _dateKey(date);
    return completions[dateKey] ?? false;
  }

  // Toggle completion for a specific date
  Habit toggleCompletion(DateTime date) {
    final dateKey = _dateKey(date);
    final newCompletions = Map<String, bool>.from(completions);
    newCompletions[dateKey] = !(newCompletions[dateKey] ?? false);
    return copyWith(completions: newCompletions);
  }

  // Get completion rate for current week
  double getWeekCompletionRate() {
    final now = DateTime.now();
    final weekStart = now.subtract(Duration(days: now.weekday - 1));
    int completed = 0;
    int total = 0;

    for (int i = 0; i < 7; i++) {
      final date = weekStart.add(Duration(days: i));
      if (date.isBefore(now) || date.day == now.day) {
        total++;
        if (isCompletedForDate(date)) {
          completed++;
        }
      }
    }

    return total > 0 ? completed / total : 0.0;
  }

  // Get completion rate for current month
  double getMonthCompletionRate() {
    final now = DateTime.now();
    final monthStart = DateTime(now.year, now.month, 1);
    int completed = 0;
    int total = 0;

    for (int i = 0; i < now.day; i++) {
      final date = monthStart.add(Duration(days: i));
      total++;
      if (isCompletedForDate(date)) {
        completed++;
      }
    }

    return total > 0 ? completed / total : 0.0;
  }

  // Get streak (consecutive days completed)
  int getCurrentStreak() {
    final now = DateTime.now();
    int streak = 0;
    DateTime currentDate = now;

    // Check today and go backwards
    while (true) {
      if (isCompletedForDate(currentDate)) {
        streak++;
        currentDate = currentDate.subtract(const Duration(days: 1));
      } else {
        break;
      }
    }

    return streak;
  }

  // Get total completions
  int getTotalCompletions() {
    return completions.values.where((completed) => completed).length;
  }

  // Helper method to create date key
  String _dateKey(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }
}

