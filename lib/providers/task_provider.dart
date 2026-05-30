import 'package:flutter/material.dart';

import '../models/task_model.dart';

class TaskProvider extends ChangeNotifier {

  final List<TaskModel> _tasks = [];

  bool _isLoading = false;

  String? _error;

  List<TaskModel> get tasks => _tasks;

  bool get isLoading => _isLoading;

  String? get error => _error;

  Future<void> addTask(String title) async {

    if(title.trim().isEmpty){

      _error = "Task title cannot be empty";

      notifyListeners();

      return;
    }

    try {

      _isLoading = true;

      notifyListeners();

      await Future.delayed(
        const Duration(seconds: 1),
      );

      _tasks.add(
        TaskModel(title: title),
      );

      _error = null;

      _isLoading = false;

      notifyListeners();

    } catch(e){

      _error = "Something went wrong";

      _isLoading = false;

      notifyListeners();
    }
  }

  void removeTask(TaskModel task){

    _tasks.remove(task);

    notifyListeners();
  }
}