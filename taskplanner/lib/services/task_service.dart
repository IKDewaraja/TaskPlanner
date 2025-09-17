import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:taskplanner/models/task_model.dart';

class TaskService {
  //reference to the firestore collection
  final CollectionReference _taskCollection = FirebaseFirestore.instance
      .collection("tasks");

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
      final DocumentReference docRef = await _taskCollection.add(data);

      //update the task with the generated ID
      await docRef.update({"id": docRef.id});
      print("Task added with ID : ${docRef.id}");
    } catch (error) {
      print("Error adding task: $error");
    }
  }

  //method to get all the tasks from the firestore collection
  Stream<List<Task>> getTasks() {
    return _taskCollection.snapshots().map(
      (snapshot) =>
          snapshot.docs
              .map(
                (doc) =>
                    Task.fromJson(doc.data() as Map<String, dynamic>, doc.id),
              )
              .toList(),
    );
  }

  //method to update a task in the firestore collection
  Future<void> updateTask(Task task) async {
    try {
  final Map<String, dynamic> data = task.toJson();
  await _taskCollection.doc(task.id).update(data);
  print("Task Updated");
}  catch (error) {
  print("Error updating task: $error");

}
  }

  //method to delete a task from the firestore collection

  Future<void> deleteTask(String id) async {
    try {
      await _taskCollection.doc(id).delete();
      print("Task Deleted");
    } catch (error) {
      print("Error deleting task:$error");
    }
  }
}
