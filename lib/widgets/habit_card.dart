import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../models/habit.dart';
import '../providers/habit_provider.dart';
import '../screens/add_edit_habit_screen.dart';

class HabitCard extends StatelessWidget {
  final Habit habit;

  const HabitCard({super.key, required this.habit});

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now();
    final isCompletedToday = habit.isCompletedForDate(today);
    final completionRate = habit.getWeekCompletionRate();
    final streak = habit.getCurrentStreak();

    return Card(
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => AddEditHabitScreen(habit: habit),
            ),
          );
        },
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Color(habit.colorValue).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      _getIconData(habit.icon),
                      color: Color(habit.colorValue),
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          habit.name,
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        if (habit.description.isNotEmpty) ...[
                          const SizedBox(height: 4),
                          Text(
                            habit.description,
                            style: Theme.of(context).textTheme.bodyMedium,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ],
                    ),
                  ),
                  IconButton(
                    icon: Icon(
                      isCompletedToday ? Icons.check_circle : Icons.circle_outlined,
                      color: isCompletedToday
                          ? Color(habit.colorValue)
                          : Colors.grey[400],
                      size: 32,
                    ),
                    onPressed: () {
                      Provider.of<HabitProvider>(context, listen: false)
                          .toggleHabitCompletion(habit, today);
                    },
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  _buildStatChip(
                    context,
                    Icons.local_fire_department,
                    '$streak',
                    'Streak',
                    Colors.orange,
                  ),
                  const SizedBox(width: 8),
                  _buildStatChip(
                    context,
                    Icons.trending_up,
                    '${(completionRate * 100).toInt()}%',
                    'This Week',
                    Colors.blue,
                  ),
                ],
              ),
              const SizedBox(height: 12),
              _buildWeekView(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatChip(
    BuildContext context,
    IconData icon,
    String value,
    String label,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(width: 4),
          Text(
            value,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWeekView(BuildContext context) {
    final today = DateTime.now();
    final weekStart = today.subtract(Duration(days: today.weekday - 1));

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(7, (index) {
        final date = weekStart.add(Duration(days: index));
        final isCompleted = habit.isCompletedForDate(date);
        final isToday = date.day == today.day &&
            date.month == today.month &&
            date.year == today.year;

        return Flexible(
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 2),
            constraints: const BoxConstraints(
              minWidth: 28,
              maxWidth: 40,
            ),
            height: 28,
            decoration: BoxDecoration(
              color: isCompleted
                  ? Color(habit.colorValue)
                  : (isToday
                      ? Color(habit.colorValue).withOpacity(0.2)
                      : Colors.grey[200]),
              borderRadius: BorderRadius.circular(6),
              border: isToday
                  ? Border.all(color: Color(habit.colorValue), width: 2)
                  : null,
            ),
            child: Center(
              child: Text(
                DateFormat('E').format(date)[0],
                style: TextStyle(
                  color: isCompleted
                      ? Colors.white
                      : (isToday ? Color(habit.colorValue) : Colors.grey[600]),
                  fontSize: 10,
                  fontWeight: isToday ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ),
          ),
        );
      }),
    );
  }

  IconData _getIconData(String iconName) {
    switch (iconName) {
      case 'fitness_center':
        return Icons.fitness_center;
      case 'local_dining':
        return Icons.local_dining;
      case 'book':
        return Icons.book;
      case 'water_drop':
        return Icons.water_drop;
      case 'self_improvement':
        return Icons.self_improvement;
      case 'bedtime':
        return Icons.bedtime;
      case 'sports_esports':
        return Icons.sports_esports;
      case 'music_note':
        return Icons.music_note;
      case 'school':
        return Icons.school;
      case 'work':
        return Icons.work;
      case 'directions_run':
        return Icons.directions_run;
      case 'spa':
        return Icons.spa;
      default:
        return Icons.check_circle;
    }
  }
}

