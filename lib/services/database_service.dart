import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/task.dart';

class DatabaseService {
  final DatabaseReference _database = FirebaseDatabase.instance.ref();
  User? _currentUser;

  // Set current user
  void setCurrentUser(User? user) {
    _currentUser = user;
  }

  // Get user's tasks reference
  DatabaseReference get _tasksRef {
    if (_currentUser == null) {
      throw Exception('No user logged in');
    }
    return _database.child('users').child(_currentUser!.uid).child('tasks');
  }

  // Add a new task
  Future<void> addTask(Task task) async {
    try {
      await _tasksRef.child(task.id).set(task.toMap());
    } catch (e) {
      print('Add task error: $e');
      rethrow;
    }
  }

  // Get all tasks for the current user
  Stream<List<Task>> getTasks() {
    try {
      return _tasksRef.onValue.map((event) {
        final List<Task> tasks = [];
        if (event.snapshot.value != null) {
          Map<dynamic, dynamic> tasksMap = event.snapshot.value as Map;
          tasksMap.forEach((key, value) {
            Map<String, dynamic> taskMap = Map<String, dynamic>.from(value);
            tasks.add(Task.fromMap(taskMap));
          });
        }
        // Sort tasks by creation date (newest first)
        tasks.sort((a, b) => b.createdAt.compareTo(a.createdAt));
        return tasks;
      });
    } catch (e) {
      print('Get tasks error: $e');
      return Stream.value([]);
    }
  }

  // Update a task
  Future<void> updateTask(Task task) async {
    try {
      await _tasksRef.child(task.id).update(task.toMap());
    } catch (e) {
      print('Update task error: $e');
      rethrow;
    }
  }

  // Delete a task
  Future<void> deleteTask(String taskId) async {
    try {
      await _tasksRef.child(taskId).remove();
    } catch (e) {
      print('Delete task error: $e');
      rethrow;
    }
  }

  // Toggle task completion status
  Future<void> toggleTaskCompletion(Task task) async {
    try {
      final updatedTask = task.copyWith(
        isCompleted: !task.isCompleted,
        updatedAt: DateTime.now(),
      );
      await updateTask(updatedTask);
    } catch (e) {
      print('Toggle task completion error: $e');
      rethrow;
    }
  }
}
