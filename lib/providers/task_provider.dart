import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../models/task.dart';
import '../services/database_service.dart';
import 'package:firebase_auth/firebase_auth.dart';

class TaskProvider with ChangeNotifier {
  final DatabaseService _databaseService = DatabaseService();
  List<Task> _tasks = [];
  bool _isLoading = false;
  String? _errorMessage;

  // Getters
  List<Task> get tasks => _tasks;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  List<Task> get completedTasks => _tasks.where((task) => task.isCompleted).toList();
  List<Task> get pendingTasks => _tasks.where((task) => !task.isCompleted).toList();

  // Constructor
  TaskProvider() {
    _initializeTasks();
  }

  // Initialize tasks listener
  void _initializeTasks() {
    User? currentUser = FirebaseAuth.instance.currentUser;
    if (currentUser != null) {
      _databaseService.setCurrentUser(currentUser);
      _databaseService.getTasks().listen((tasks) {
        _tasks = tasks;
        notifyListeners();
      });
    }
  }

  // Set current user (called when user signs in)
  void setCurrentUser(User? user) {
    if (user != null) {
      _databaseService.setCurrentUser(user);
      _databaseService.getTasks().listen((tasks) {
        _tasks = tasks;
        notifyListeners();
      });
    } else {
      _tasks.clear();
      notifyListeners();
    }
  }

  // Set loading state
  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  // Set error message
  void _setError(String? error) {
    _errorMessage = error;
    notifyListeners();
  }

  // Add a new task
  Future<bool> addTask(String title, {String description = ''}) async {
    _setLoading(true);
    _setError(null);

    try {
      final newTask = Task(
        id: const Uuid().v4(),
        title: title,
        description: description,
        createdAt: DateTime.now(),
      );

      await _databaseService.addTask(newTask);
      _setLoading(false);
      return true;
    } catch (e) {
      _setError('Failed to add task: ${e.toString()}');
      _setLoading(false);
      return false;
    }
  }

  // Update a task
  Future<bool> updateTask(Task task, {String? title, String? description}) async {
    _setLoading(true);
    _setError(null);

    try {
      final updatedTask = task.copyWith(
        title: title,
        description: description,
        updatedAt: DateTime.now(),
      );

      await _databaseService.updateTask(updatedTask);
      _setLoading(false);
      return true;
    } catch (e) {
      _setError('Failed to update task: ${e.toString()}');
      _setLoading(false);
      return false;
    }
  }

  // Toggle task completion
  Future<bool> toggleTaskCompletion(Task task) async {
    _setLoading(true);
    _setError(null);

    try {
      await _databaseService.toggleTaskCompletion(task);
      _setLoading(false);
      return true;
    } catch (e) {
      _setError('Failed to update task: ${e.toString()}');
      _setLoading(false);
      return false;
    }
  }

  // Delete a task
  Future<bool> deleteTask(Task task) async {
    _setLoading(true);
    _setError(null);

    try {
      await _databaseService.deleteTask(task.id);
      _setLoading(false);
      return true;
    } catch (e) {
      _setError('Failed to delete task: ${e.toString()}');
      _setLoading(false);
      return false;
    }
  }

  // Clear error message
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  // Get task statistics
  Map<String, int> get statistics {
    return {
      'total': _tasks.length,
      'completed': completedTasks.length,
      'pending': pendingTasks.length,
    };
  }
}
