import 'package:flutter/material.dart';
import 'create_habit_screen.dart';

class DailyHabit {
  final String id;
  final String title;
  final String category;
  final String dailyGoal;
  bool isCompleted;

  DailyHabit({
    required this.id,
    required this.title,
    required this.category,
    required this.dailyGoal,
    this.isCompleted = false,
  });
}

class HomeDashboardScreen extends StatefulWidget {
  const HomeDashboardScreen({super.key});

  @override
  State<HomeDashboardScreen> createState() => _HomeDashboardScreenState();
}

class _HomeDashboardScreenState extends State<HomeDashboardScreen> {
  final List<DailyHabit> _habits = [
    DailyHabit(
      id: '1',
      title: 'Morning Hydration',
      category: 'Health',
      dailyGoal: '2 Liters',
      isCompleted: true,
    ),
    DailyHabit(
      id: '2',
      title: '20 Min Deep Focus',
      category: 'Productivity',
      dailyGoal: '20 Mins',
      isCompleted: true,
    ),
    DailyHabit(
      id: '3',
      title: 'Read 15 Pages',
      category: 'Growth',
      dailyGoal: '15 Pages',
      isCompleted: false,
    ),
    DailyHabit(
      id: '4',
      title: 'Evening Walk',
      category: 'Fitness',
      dailyGoal: '30 Mins',
      isCompleted: false,
    ),
  ];

  final int _currentStreak = 7;

  int get _completedCount => _habits.where((h) => h.isCompleted).length;
  double get _progress =>
      _habits.isEmpty ? 0 : _completedCount / _habits.length;

  @override
  Widget build(BuildContext context) {
    final progressPercent = (_progress * 100).round();

    return Scaffold(
      backgroundColor: const Color(0xFF0D0F14),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D0F14),
        elevation: 0,
        title: const Text(
          'HIVE',
          style: TextStyle(
            fontWeight: FontWeight.w900,
            letterSpacing: 4,
            color: Color(0xFFFFB800),
          ),
        ),
        centerTitle: true,
      ),
      floatingActionButton: FloatingActionButton(
        key: const Key('addHabitFab'),
        backgroundColor: const Color(0xFFFFB800),
        foregroundColor: const Color(0xFF0D0F14),
        onPressed: () async {
          final newHabit = await Navigator.of(context).push<DailyHabit>(
            MaterialPageRoute(builder: (_) => const CreateHabitScreen()),
          );
          if (newHabit != null && mounted) {
            setState(() {
              _habits.add(newHabit);
            });
          }
        },
        child: const Icon(Icons.add),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            // Top stats row: Completed Tasks & Streaks
            Row(
              children: [
                Expanded(
                  child: _StatCard(
                    title: 'Completed Tasks',
                    value: '$_completedCount / ${_habits.length}',
                    icon: Icons.check_circle_outline,
                    accentColor: const Color(0xFF4CAF50),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: _StatCard(
                    title: 'Streaks',
                    value: '$_currentStreak Days',
                    icon: Icons.local_fire_department,
                    accentColor: const Color(0xFFFFB800),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Progress card
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: const Color(0xFF161A23),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.08),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Progress',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        '$progressPercent%',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFFFFB800),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      value: _progress,
                      minHeight: 10,
                      backgroundColor: Colors.white.withValues(alpha: 0.08),
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        Color(0xFFFFB800),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Daily Habits section
            const Text(
              'Daily Habits',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 12),
            ..._habits.map(
              (habit) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: InkWell(
                  key: Key('habit_${habit.id}'),
                  borderRadius: BorderRadius.circular(14),
                  onTap: () {
                    setState(() {
                      habit.isCompleted = !habit.isCompleted;
                    });
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF161A23),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: habit.isCompleted
                            ? const Color(0xFFFFB800).withValues(alpha: 0.45)
                            : Colors.white.withValues(alpha: 0.08),
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          habit.isCompleted
                              ? Icons.check_circle
                              : Icons.radio_button_unchecked,
                          color: habit.isCompleted
                              ? const Color(0xFFFFB800)
                              : Colors.white.withValues(alpha: 0.4),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                habit.title,
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  color: habit.isCompleted
                                      ? Colors.white.withValues(alpha: 0.55)
                                      : Colors.white,
                                  decoration: habit.isCompleted
                                      ? TextDecoration.lineThrough
                                      : null,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                '${habit.category} • Goal: ${habit.dailyGoal}',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.white.withValues(alpha: 0.45),
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          key: Key('edit_habit_${habit.id}'),
                          icon: Icon(
                            Icons.edit_outlined,
                            size: 20,
                            color: Colors.white.withValues(alpha: 0.6),
                          ),
                          onPressed: () async {
                            final updated =
                                await Navigator.of(context).push<DailyHabit>(
                              MaterialPageRoute(
                                builder: (_) =>
                                    CreateHabitScreen(initialHabit: habit),
                              ),
                            );
                            if (updated != null && mounted) {
                              setState(() {
                                final idx = _habits
                                    .indexWhere((h) => h.id == habit.id);
                                if (idx != -1) {
                                  _habits[idx] = updated;
                                }
                              });
                            }
                          },
                        ),
                        IconButton(
                          key: Key('delete_habit_${habit.id}'),
                          icon: Icon(
                            Icons.delete_outline,
                            size: 20,
                            color: Colors.redAccent.withValues(alpha: 0.8),
                          ),
                          onPressed: () {
                            setState(() {
                              _habits.removeWhere((h) => h.id == habit.id);
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color accentColor;

  const _StatCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF161A23),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.08),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: accentColor, size: 26),
          const SizedBox(height: 12),
          Text(
            value,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: TextStyle(
              fontSize: 12,
              color: Colors.white.withValues(alpha: 0.55),
            ),
          ),
        ],
      ),
    );
  }
}
