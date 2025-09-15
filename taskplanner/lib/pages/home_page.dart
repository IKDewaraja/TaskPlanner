import 'package:flutter/material.dart';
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

                  //TASK: implment dispose
                  super.dispose();
                  _taskController.dispose();
                }

  //show Dialog Box
  void _showAddTaskDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Add New Task'),
          content: TextField(
            controller: _taskController,
            decoration: InputDecoration(
              hintText: 'Enter task name',
              border: OutlineInputBorder(),
            ),
          ),


          actions: [
            //cancel button
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text('Cancel'),
            ),


            //save button
            TextButton(
              onPressed: () async {
                await TaskService().addTask(_taskController.text);
                _taskController.clear();
                Navigator.of(context).pop();
             
              },
              child: Text('Save'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _showAddTaskDialog();
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
