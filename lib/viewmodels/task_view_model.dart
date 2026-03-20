import 'package:flutter/foundation.dart';
import '../models/task_model.dart';
import '../repositories/hive_repository.dart';

class TaskViewModel extends ChangeNotifier {
  final HiveRepository _repository;

  List<Task> _tasks = [];
  String _searchQuery = '';

  List<Task> get tasks {
    if (_searchQuery.isEmpty) return _tasks;
    return _tasks
        .where((task) =>
            task.title.toLowerCase().contains(_searchQuery.toLowerCase()))
        .toList();
  }

  String get searchQuery => _searchQuery;

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  TaskViewModel(this._repository) {
    _loadTasks();
  }

  void _loadTasks() {
    _tasks = _repository.getTasks();
    notifyListeners();
  }

  Future<void> addTask(String id, String title) async {
    final newTask = Task(id: id, title: title);
    await _repository.addTask(newTask);
    _loadTasks();
  }

  Future<void> toggleTaskCompletion(Task task) async {
    task.isCompleted = !task.isCompleted;
    await _repository.updateTask(task);
    _loadTasks();
  }

  Future<void> editTask(Task task, String newTitle) async {
    task.title = newTitle;
    await _repository.updateTask(task);
    _loadTasks();
  }

  Future<void> deleteTask(String id) async {
    await _repository.deleteTask(id);
    _loadTasks();
  }
}
