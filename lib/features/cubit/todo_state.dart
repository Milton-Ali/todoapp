
import '../todo_model.dart';

class TodoState {
  final List<TodoModel> todoList;
  final bool isLoading;

  TodoState({required this.todoList, required this.isLoading});

  // copyWith method
  TodoState copyWith({List<TodoModel>? todoList, bool? isLoading}) {
    return TodoState(
      todoList: todoList ?? this.todoList,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}
