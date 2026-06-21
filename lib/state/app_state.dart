import 'package:flutter/foundation.dart';
import '../models/task.dart';
import '../models/user.dart';

class AppState extends ChangeNotifier {
  AppUser? _currentUser;
  final List<Task> _tasks = [];
  DateTime _selectedDate = DateTime.now();

  AppUser? get currentUser => _currentUser;
  List<Task> get tasks => _tasks;
  DateTime get selectedDate => _selectedDate;

  AppState() {
    _addDefaultTasks();
  }

  void _addDefaultTasks() {
    final today = DateTime.now();
    _tasks.addAll([
      Task(
        id: '1',
        text: 'Aprender conceitos de gerência de estado no Flutter',
        isCompleted: true,
        date: today,
      ),
      Task(
        id: '2',
        text: 'Desenvolver a interface do aplicativo tasks_calendar',
        isCompleted: false,
        date: today,
      ),
      Task(
        id: '3',
        text: 'Criar o calendário customizado com Material Design',
        isCompleted: false,
        date: today,
      ),
    ]);
  }

  void login(String email, String ra) {
    _currentUser = AppUser(email: email, ra: ra);
    notifyListeners();
  }

  void logout() {
    _currentUser = null;
    notifyListeners();
  }

  void selectDate(DateTime date) {
    _selectedDate = date;
    notifyListeners();
  }

  List<Task> getTasksForSelectedDate() {
    return _tasks.where((task) {
      return task.date.year == _selectedDate.year &&
          task.date.month == _selectedDate.month &&
          task.date.day == _selectedDate.day;
    }).toList();
  }

  void addTask(String text) {
    if (text.trim().isEmpty) return;
    final newTask = Task(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      text: text.trim(),
      date: _selectedDate,
    );
    _tasks.insert(0, newTask);
    notifyListeners();
  }

  void toggleTask(String taskId) {
    final index = _tasks.indexWhere((task) => task.id == taskId);
    if (index != -1) {
      _tasks[index].isCompleted = !_tasks[index].isCompleted;
      notifyListeners();
    }
  }

  void deleteTask(String taskId) {
    _tasks.removeWhere((task) => task.id == taskId);
    notifyListeners();
  }
}
