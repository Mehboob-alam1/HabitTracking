import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/habit.dart';

class HabitService {
  static const String _habitsKey = 'habits';

  // Load all habits from storage
  Future<List<Habit>> loadHabits() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final habitsJson = prefs.getString(_habitsKey);

      if (habitsJson == null) {
        return [];
      }

      final List<dynamic> decoded = json.decode(habitsJson);
      return decoded.map((json) => Habit.fromJson(json as Map<String, dynamic>)).toList();
    } catch (e) {
      return [];
    }
  }

  // Save all habits to storage
  Future<bool> saveHabits(List<Habit> habits) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final habitsJson = json.encode(habits.map((habit) => habit.toJson()).toList());
      return await prefs.setString(_habitsKey, habitsJson);
    } catch (e) {
      return false;
    }
  }

  // Add a new habit
  Future<bool> addHabit(Habit habit) async {
    final habits = await loadHabits();
    habits.add(habit);
    return await saveHabits(habits);
  }

  // Update an existing habit
  Future<bool> updateHabit(Habit habit) async {
    final habits = await loadHabits();
    final index = habits.indexWhere((h) => h.id == habit.id);
    if (index != -1) {
      habits[index] = habit;
      return await saveHabits(habits);
    }
    return false;
  }

  // Delete a habit
  Future<bool> deleteHabit(String habitId) async {
    final habits = await loadHabits();
    habits.removeWhere((h) => h.id == habitId);
    return await saveHabits(habits);
  }
}

