import 'package:flutter/material.dart';

void main() {
  runApp(const HabitTrackerApp());
}

// Model Data Habit
class Habit {
  String name;
  bool isDone;

  Habit({required this.name, this.isDone = false});
}

// 1. STATELESS WIDGET: Root Aplikasi
class HabitTrackerApp extends StatelessWidget {
  const HabitTrackerApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Habit Tracker',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const HabitListScreen(),
    );
  }
}

// 2. STATEFUL WIDGET: Layar Utama yang menyimpan state (daftar habit)
class HabitListScreen extends StatefulWidget {
  const HabitListScreen({Key? key}) : super(key: key);

  @override
  State<HabitListScreen> createState() => _HabitListScreenState();
}

class _HabitListScreenState extends State<HabitListScreen> {
  // State: List dari habit yang akan berubah-ubah
  List<Habit> habits = [
    Habit(name: 'Minum air'),
    Habit(name: 'Belajar Flutter'),
    Habit(name: 'Olahraga'),
    Habit(name: 'Membaca buku'),
  ];

  final TextEditingController _controller = TextEditingController();

  // Fungsi menambah habit
  void _addHabit(String name) {
    if (name.trim().isNotEmpty) {
      setState(() {
        habits.add(Habit(name: name));
      });
      _controller.clear();
    }
  }

  // Fungsi menandai habit (toggle)
  void _toggleHabit(int index) {
    setState(() {
      habits[index].isDone = !habits[index].isDone;
    });
  }

  // Fungsi menghapus habit
  void _deleteHabit(int index) {
    setState(() {
      habits.removeAt(index);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Habit Tracker'),
      ),
      body: Column(
        children: [
          // Input area
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: 'Tambah habit baru (misal: "Belajar Flutter")',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: () => _addHabit(_controller.text),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 20),
                  ),
                  child: const Icon(Icons.add),
                ),
              ],
            ),
          ),
          // List Habit Area
          Expanded(
            child: ListView.builder(
              itemCount: habits.length,
              itemBuilder: (context, index) {
                // Menggunakan Stateless Widget untuk setiap item
                return HabitTile(
                  habit: habits[index],
                  onToggle: () => _toggleHabit(index),
                  onDelete: () => _deleteHabit(index),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// 3. STATELESS WIDGET: Komponen UI untuk masing-masing item Habit
class HabitTile extends StatelessWidget {
  final Habit habit;
  final VoidCallback onToggle;
  final VoidCallback onDelete;

  const HabitTile({
    Key? key,
    required this.habit,
    required this.onToggle,
    required this.onDelete,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: ListTile(
        leading: Checkbox(
          value: habit.isDone,
          onChanged: (value) => onToggle(),
        ),
        title: Text(
          habit.name,
          style: TextStyle(
            decoration: habit.isDone ? TextDecoration.lineThrough : TextDecoration.none,
            color: habit.isDone ? Colors.grey : Colors.black,
          ),
        ),
        trailing: IconButton(
          icon: const Icon(Icons.close, color: Colors.red),
          onPressed: onDelete,
        ),
      ),
    );
  }
}
