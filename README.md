

# Todo List App 📋

Ứng dụng Flutter quản lý danh sách việc cần làm (Todo). Đây là bài tập thực hành về **Global State**: danh sách tasks được chia sẻ giữa nhiều màn hình, và cần sử dụng **Riverpod** (hoặc BLoC) để quản lý state.

## 📱 Screenshots

<p align="center">
	<img src="screenshots/Screenshot-1.png" alt="Home screen" width="300">
</p>

<p align="center">
	<img src="screenshots/Screenshot-2.png" alt="Add Task screen" width="300">
</p>

---

## 🎯 Mục tiêu học tập

Dự án này giúp bạn nắm vững các kiến thức sau:

### 1. Quản lý Global State (Riverpod / BLoC)
- Tạo một provider (ví dụ `StateNotifierProvider`) để lưu danh sách tasks.
- Tiêu thụ provider từ nhiều màn hình (sử dụng `ref.watch` / `ref.read`).

### 2. Đồng bộ UI khi state thay đổi
- Khi thêm task ở màn `AddTaskScreen` và gọi `Navigator.pop()`, màn `HomeScreen` phải tự động cập nhật vì nó đang `watch` provider.

### 3. Model class cho Task
- Tổ chức dữ liệu bằng `Task` model (`lib/models/task.dart`) và dùng `copyWith()` để cập nhật.

---

## 🔎 Ví dụ code (chỉ đoạn quan trọng)

### Provider (ví dụ trong `lib/providers/task_provider.dart`)
```dart
final taskProvider = StateNotifierProvider<TaskNotifier, List<Task>>((ref) {
	return TaskNotifier();
});

class TaskNotifier extends StateNotifier<List<Task>> {
	TaskNotifier() : super([]);

	void addTask(String title) {
		final newTask = Task(id: DateTime.now().toString(), title: title);
		state = [...state, newTask];
	}
}
```

### Thêm task trong `AddTaskScreen`
```dart
final taskNotifier = ref.read(taskProvider.notifier);
taskNotifier.addTask(_textController.text.trim());
Navigator.pop(context); // Home sẽ tự cập nhật vì đang watch provider
```

### Lắng nghe trong `HomeScreen`
```dart
final tasks = ref.watch(taskProvider); // rebuild khi tasks thay đổi
```

---

## 📁 Cấu trúc dự án & nhiệm vụ các file

```
lib/
├── main.dart                     # Entry point, ProviderScope wrapper
├── models/
│   └── task.dart                 # Model Task (id, title, isCompleted)
├── providers/
│   └── task_provider.dart        # Riverpod StateNotifier + provider
└── screens/
		├── home_screen.dart          # Hiển thị danh sách, watch provider
		└── add_task_screen.dart      # Form thêm task, gọi provider.addTask()
```

### nhiệm vụ tóm tắt
- `main.dart`: bọc app bằng `ProviderScope` và khởi tạo `HomeScreen`.
- `task.dart`: định nghĩa `Task` model và `copyWith`.
- `task_provider.dart`: logic thêm/xóa/toggle tasks (global source of truth).
- `home_screen.dart`: hiển thị list, dùng `ref.watch(taskProvider)` để auto-update.
- `add_task_screen.dart`: form nhập, gọi `ref.read(taskProvider.notifier).addTask(...)` và `Navigator.pop()`.

---

## ✅ Tiêu chí nghiệm thu & trạng thái hiện tại

Checklist (theo yêu cầu bài tập):

- [x] Dùng Riverpod để quản lý state toàn cục (`lib/providers/task_provider.dart`).
- [x] Có `Task` model (`lib/models/task.dart`).
- [x] Có màn hình chính hiển thị danh sách (`lib/screens/home_screen.dart`).
- [x] Có màn hình thêm task (`lib/screens/add_task_screen.dart`).
- [x] Khi thêm task và `Navigator.pop()`, Home tự động cập nhật (Home dùng `ref.watch`).

Nhận xét: Tất cả yêu cầu chính (shared state, Riverpod, auto-update sau pop) đã được triển khai trong code hiện tại.

---

## 🚀 Cách chạy ứng dụng

1. Mở terminal ở thư mục dự án:

```powershell
cd c:\Users\Admin\Desktop\CCNLTHD\BT_Chuong7\todo_list_app
flutter pub get
flutter run
```

2. Trong app: Màn Home ban đầu có thể rỗng. Nhấn nút + để vào màn thêm task, nhập nội dung, nhấn Lưu. Sau khi `Navigator.pop()`, Home sẽ hiển thị task mới.

---

## 🧪 Kiểm thử (gợi ý)

- Viết widget test để mô phỏng flow add->pop và assert rằng `HomeScreen` hiển thị item mới.
- Trong test, bọc widget bằng `ProviderScope` để provider hoạt động.

Ví dụ ý tưởng test:
```dart
testWidgets('add task flows updates home', (tester) async {
	await tester.pumpWidget(ProviderScope(child: MyApp()));
	// Điều hướng, nhập task, lưu, pumpAndSettle
	// Kiểm tra widget list chứa task mới
});
```

---

## ⚠️ Troubleshooting

- Nếu `ref.watch(taskProvider)` không rebuild UI, kiểm tra xem widget có thực sự là ConsumerWidget / ConsumerStatefulWidget và ProviderScope đang bọc app.
- Nếu task không thêm được, debug `TaskNotifier.addTask` để chắc `state = [...state, newTask]` được gọi.

---

## 👨‍💻 Tác giả

**Bài tập:** Lập trình thiết bị di động - Chương 7
**Chủ đề:** State Management toàn cục (Riverpod), navigation và widget testing
**Ngày:** 26/10/2025

---

## 📝 License

This project is for educational purposes.


