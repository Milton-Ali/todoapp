import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:new_todo_app/features/cubit/todo_state.dart';
import 'package:new_todo_app/features/todo_model.dart';

class TodoCubit extends Cubit<TodoState> {
  TodoCubit() : super(TodoState(todoList: [], isLoading: false));

  void addTodo(String todo) {
    if (todo.isEmpty) return;
    final newTodo = TodoModel(title: todo, isCompleted: false);
    final updatedList = List<TodoModel>.from(state.todoList)..add(newTodo);
    emit(state.copyWith(todoList: updatedList));
  }

  void remove(int index) {
    final updatedList = List<TodoModel>.from(state.todoList)..removeAt(index);
    emit(state.copyWith(todoList: updatedList));
  }

  void toggleComplated(int index) {
    final updatedList = List<TodoModel>.from(state.todoList);
    updatedList[index] = updatedList[index].copyWith(
      isCompleted: !updatedList[index].isCompleted,
    );
    emit(state.copyWith(todoList: updatedList));
  }
}
