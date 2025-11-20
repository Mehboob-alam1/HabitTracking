import 'package:flutter/foundation.dart';
import '../models/habit.dart';
import '../services/habit_service.dart';

class HabitProvider with ChangeNotifier {
  final HabitService _habitService = HabitService();
  List<Habit> _habits = [];
  bool _isLoading = false;

  List<Habit> get habits => _habits;
  bool get isLoading => _isLoading;

  HabitProvider() {
    loadHabits();
  }

  // Load habits from storage
  Future<void> loadHabits() async {
    _isLoading = true;
    notifyListeners();

    _habits = await _habitService.loadHabits();
    _isLoading = false;
    notifyListeners();
  }

  // Add a new habit
  Future<bool> addHabit(Habit habit) async {
    final success = await _habitService.addHabit(habit);
    if (success) {
      _habits.add(habit);
      notifyListeners();
    }
    return success;
  }

  // Update an existing habit
  Future<bool> updateHabit(Habit habit) async {
    final success = await _habitService.updateHabit(habit);
    if (success) {
      final index = _habits.indexWhere((h) => h.id == habit.id);
      if (index != -1) {
        _habits[index] = habit;
        notifyListeners();
      }
    }
    return success;
  }

  // Delete a habit
  Future<bool> deleteHabit(String habitId) async {
    final success = await _habitService.deleteHabit(habitId);
    if (success) {
      _habits.removeWhere((h) => h.id == habitId);
      notifyListeners();
    }
    return success;
  }

  // Toggle completion for a habit on a specific date
  Future<bool> toggleHabitCompletion(Habit habit, DateTime date) async {
    final updatedHabit = habit.toggleCompletion(date);
    return await updateHabit(updatedHabit);
  }
}

