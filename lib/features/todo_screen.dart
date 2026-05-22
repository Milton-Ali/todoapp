import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:new_todo_app/features/cubit/todo_cubit.dart';
import 'package:new_todo_app/features/cubit/todo_state.dart';

class TodoScreen extends StatelessWidget {
  const TodoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // TextField controller
    final TextEditingController controller = TextEditingController();
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "TodoApp",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.yellow,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text("Todo List:", style: TextStyle(fontSize: 18)),

            // Show My Todo list
            Expanded(
              child: BlocBuilder<TodoCubit, TodoState>(
                builder: (context, state) {
                  if (state.todoList.isEmpty) {
                    return Center(child: Text("No Todos"));
                  }
                  return ListView.builder(
                    itemCount: state.todoList.length,
                    itemBuilder: (_, index) {
                      return ListTile(
                        leading: Checkbox(
                          value: state.todoList[index].isCompleted,
                          onChanged: (value){
                            context.read<TodoCubit>().toggleComplated(index);
                          },
                        ),
                        title: Text(state.todoList[index].title),
                        trailing: IconButton(
                          onPressed: () {
                            context.read<TodoCubit>().remove(index);
                          },
                          icon: Icon(Icons.delete,color: Colors.redAccent,),
                        ),
                      );
                    },
                  );
                },
              ),
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(0, 0, 0, 20),
              child: Container(
                padding: EdgeInsets.all(8),
                child: Row(
                  children: [
                    SizedBox(
                      height: 50,
                      width: 250,
                      child: TextField(
                        controller: controller,
                        decoration: InputDecoration(
                          hintText: 'Type your todo',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                    SizedBox(width: 8),
                    ElevatedButton(
                      onPressed: () {
                        context.read<TodoCubit>().addTodo(controller.text);
                        controller.clear();
                      },
                      child: Text("Add"),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
