import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:taskplanner/models/task_model.dart';

class TaskService {
  //reference to the firestore collection
  final CollectionReference _taskCollection 
  = FirebaseFirestore.instance.collection("tasks");

  //method to add a new task to the firestore collection
  Future<void> addTask(String taskName) async {
    try {

      //create a new task with the name and current time
    
    final task = Task(
      id: "",
      name: taskName,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      isUpdated: false,
    );

    //convert the task to a map
    final Map<String, dynamic> data = task.toJson();

    //add the task to the firestore collection
    await _taskCollection.add(data);
    print("Task added successfully");


    } catch (e) {
      print("Error adding task: $e");
    }
  }

  
}