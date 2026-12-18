
import 'package:flutter/material.dart';
import '../models/task.dart';
import '../widgets/task_card.dart';
import 'add_task_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Task> tasks = [];
  String selectedCategory = 'All';

  void addTask() async {
    final result = await Navigator.push<Task>(
      context,
      MaterialPageRoute(
        builder: (_) => const AddTaskScreen(),
      ),
    );

    if (!mounted) return;

    if (result != null) {
      setState(() {
        tasks.add(result);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final filteredTasks = selectedCategory == 'All'
        ? tasks
        : tasks.where(
            (task) => task.category == selectedCategory,
          ).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('My To-Do List'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Wrap(
              spacing: 8,
              children: ['All', 'Study', 'Personal', 'Work']
                  .map((category) => ChoiceChip(
                        label: Text(category),
                        selected:
                            selectedCategory == category,
                        onSelected: (_) {
                          setState(() {
                            selectedCategory = category;
                          });
                        },
                      ))
                  .toList(),
            ),
            const SizedBox(height: 15),
            Expanded(
              child: filteredTasks.isEmpty
                  ? const Center(
                      child: Text('No tasks available'),
                    )
                  : ListView.builder(
                      itemCount: filteredTasks.length,
                      itemBuilder: (context, index) {
                        final task = filteredTasks[index];

                        return TaskCard(
                          task: task,
                          onToggle: () {
                            setState(() {
                              task.isCompleted =
                                  !task.isCompleted;
                            });
                          },
                          onDelete: () {
                            setState(() {
                              tasks.remove(task);
                            });
                          },
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: addTask,
        child: const Icon(Icons.add),
      ),
    );
  }
}

