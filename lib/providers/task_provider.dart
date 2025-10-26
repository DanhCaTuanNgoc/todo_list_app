import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/task.dart';

/// StateNotifier để quản lý danh sách tasks
/// Đây là nơi chứa logic để thêm, xóa, và cập nhật tasks
class TaskNotifier extends StateNotifier<List<Task>> {
  TaskNotifier() : super([]);

  /// Thêm một task mới vào danh sách
  void addTask(String title) {
    final newTask = Task(
      id: DateTime.now().toString(),
      title: title,
    );
    state = [...state, newTask];
  }

  /// Đánh dấu task hoàn thành hoặc chưa hoàn thành
  void toggleTaskCompletion(String id) {
    state = [
      for (final task in state)
        if (task.id == id)
          task.copyWith(isCompleted: !task.isCompleted)
        else
          task,
    ];
  }

  /// Xóa một task khỏi danh sách
  void removeTask(String id) {
    state = state.where((task) => task.id != id).toList();
  }

  /// Xóa tất cả tasks đã hoàn thành
  void clearCompletedTasks() {
    state = state.where((task) => !task.isCompleted).toList();
  }
}

/// Provider để truy cập TaskNotifier từ bất kỳ đâu trong app
/// Đây là Global State mà cả 2 màn hình sẽ sử dụng
final taskProvider = StateNotifierProvider<TaskNotifier, List<Task>>((ref) {
  return TaskNotifier();
});
