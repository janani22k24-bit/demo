import 'package:flutter/material.dart';
import 'home_dashboard_screen.dart';

class CreateHabitScreen extends StatefulWidget {
  final DailyHabit? initialHabit;

  const CreateHabitScreen({super.key, this.initialHabit});

  @override
  State<CreateHabitScreen> createState() => _CreateHabitScreenState();
}

class _CreateHabitScreenState extends State<CreateHabitScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _goalController = TextEditingController();

  final List<String> _categories = [
    'Health',
    'Productivity',
    'Growth',
    'Fitness',
    'Mindfulness',
  ];
  String _selectedCategory = 'Health';

  bool get _isEditing => widget.initialHabit != null;

  @override
  void initState() {
    super.initState();
    final habit = widget.initialHabit;
    if (habit != null) {
      _nameController.text = habit.title;
      _goalController.text = habit.dailyGoal;
      if (_categories.contains(habit.category)) {
        _selectedCategory = habit.category;
      }
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _goalController.dispose();
    super.dispose();
  }

  void _saveHabit() {
    if (!_formKey.currentState!.validate()) return;

    final newHabit = DailyHabit(
      id: widget.initialHabit?.id ??
          DateTime.now().millisecondsSinceEpoch.toString(),
      title: _nameController.text.trim(),
      category: _selectedCategory,
      dailyGoal: _goalController.text.trim(),
      isCompleted: widget.initialHabit?.isCompleted ?? false,
    );

    Navigator.of(context).pop(newHabit);
  }

  InputDecoration _inputDecoration({
    required String label,
    required String hint,
    required IconData icon,
  }) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
      labelStyle: TextStyle(color: Colors.white.withValues(alpha: 0.65)),
      hintStyle: TextStyle(color: Colors.white.withValues(alpha: 0.3)),
      prefixIcon: Icon(icon, color: const Color(0xFFFFB800)),
      filled: true,
      fillColor: const Color(0xFF161A23),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.08)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Color(0xFFFFB800), width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Colors.redAccent),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Colors.redAccent, width: 1.5),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D0F14),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D0F14),
        elevation: 0,
        title: Text(
          _isEditing ? 'Edit Habit' : 'Create Habit',
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFormField(
                  key: const Key('habitNameField'),
                  controller: _nameController,
                  textInputAction: TextInputAction.next,
                  style: const TextStyle(color: Colors.white),
                  decoration: _inputDecoration(
                    label: 'Habit Name',
                    hint: 'e.g., Morning Meditation',
                    icon: Icons.edit_outlined,
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter a habit name';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),
                const Text(
                  'Category',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: _categories.map((category) {
                    final isSelected = category == _selectedCategory;
                    return ChoiceChip(
                      key: Key('category_$category'),
                      label: Text(category),
                      selected: isSelected,
                      onSelected: (_) {
                        setState(() => _selectedCategory = category);
                      },
                      selectedColor: const Color(0xFFFFB800),
                      backgroundColor: const Color(0xFF161A23),
                      labelStyle: TextStyle(
                        color: isSelected
                            ? const Color(0xFF0D0F14)
                            : Colors.white.withValues(alpha: 0.75),
                        fontWeight:
                            isSelected ? FontWeight.bold : FontWeight.normal,
                      ),
                      side: BorderSide(
                        color: isSelected
                            ? const Color(0xFFFFB800)
                            : Colors.white.withValues(alpha: 0.08),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 20),
                TextFormField(
                  key: const Key('habitGoalField'),
                  controller: _goalController,
                  textInputAction: TextInputAction.done,
                  onFieldSubmitted: (_) => _saveHabit(),
                  style: const TextStyle(color: Colors.white),
                  decoration: _inputDecoration(
                    label: 'Daily Goal',
                    hint: 'e.g., 15 mins or 2 liters',
                    icon: Icons.flag_outlined,
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter a daily goal';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 32),
                SizedBox(
                  height: 52,
                  child: ElevatedButton(
                    key: const Key('saveHabitButton'),
                    onPressed: _saveHabit,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFFFB800),
                      foregroundColor: const Color(0xFF0D0F14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      textStyle: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    child: Text(_isEditing ? 'Update Habit' : 'Save Habit'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
