import 'package:flutter/material.dart';
import 'package:taskplanner/models/task_model.dart';
import 'package:taskplanner/services/task_service.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _taskController = TextEditingController();

  @override
  void dispose() {
    _taskController.dispose();
    super.dispose();
  }

  // Show dialog to add task
  void _showAddTaskDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Add New Task'),
          content: TextField(
            controller: _taskController,
            decoration: const InputDecoration(
              hintText: 'Enter task name',
              border: OutlineInputBorder(),
            ),
          ),

          actions: [
            // Cancel button
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Cancel'),
            ),

            // Save button
            TextButton(
              onPressed: () async {
                if (_taskController.text.trim().isNotEmpty) {
                  await TaskService().addTask(_taskController.text.trim());
                  _taskController.clear();
                }
                Navigator.of(context).pop();
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }

  //open a bottom sheet to edit task
  void showEditTaskBottomSheet(Task task) {
    _taskController.text = task.name;

    showModalBottomSheet(
      context: context,
      builder: (context) {
        return SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 30, horizontal: 15),
            child: SizedBox(
              height: MediaQuery.of(context).size.height * 0.6,
              child: Column(
                children: [
                  TextField(
                    controller: _taskController,
                    decoration: InputDecoration(
                      hintText: "Edit Task Name",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.blue),
                      ),
                    ),
                  ),

                  SizedBox(height: 10),

                  ElevatedButton(
                    onPressed: () async {
                      task.name = _taskController.text;
                      task.updatedAt = DateTime.now();
                      task.isUpdated = true;

                      await TaskService().updateTask(task);
                      _taskController.clear();
                      Navigator.of(context).pop();
                    },
                    child: Text("update task"),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Task Planner'), centerTitle: true),

      body: StreamBuilder<List<Task>>(
        stream: TaskService().getTasks(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return const Center(child: Text('Error loading tasks'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(
              child: Text('No tasks available. Add a new task!'),
            );
          } else {
            final List<Task> tasks = snapshot.data!;
            return ListView.builder(
              itemCount: tasks.length,
              itemBuilder: (context, index) {
                final Task task = tasks[index];


                //task card as a list tile
                return Card(
                  child: ListTile(
                    title: Text(task.name),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Created: ${task.createdAt}',
                          style: TextStyle(color: Colors.grey.shade600),
                        ),
                        Text(
                          'Updated: ${task.updatedAt}',
                          style: TextStyle(color: Colors.grey.shade600),
                        ),
                      ],
                    ),

                    trailing: IconButton(
                      onPressed: () async {
                        TaskService().deleteTask(task.id);
                      },

                      icon: Icon(
                        Icons.delete
                        ),
                    ),


                    //tap the card and edit the task
                    onTap: () {
                      showEditTaskBottomSheet(task);
                    },
                  ),
                );
              },
            );
          }
        },
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: _showAddTaskDialog,
        child: const Icon(Icons.add),
      ),
    );
  }
}
