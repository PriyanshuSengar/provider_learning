import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/task_provider.dart';
import 'add_task_screen.dart';

class TaskListScreen extends StatelessWidget {

  const TaskListScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Provider Todo App"),
      ),

      body: Consumer<TaskProvider>(

        builder: (context, provider, child) {

          return Column(

            children: [

              const SizedBox(height: 20),

              Text(
                "Total Tasks : ${provider.tasks.length}",
                style: const TextStyle(
                  fontSize: 20,
                ),
              ),

              Expanded(

                child: ListView.builder(

                  itemCount: provider.tasks.length,

                  itemBuilder: (context, index) {

                    final task =
                        provider.tasks[index];

                    return ListTile(

                      title: Text(task.title),

                      trailing: IconButton(

                        onPressed: () {

                          provider.removeTask(task);
                        },

                        icon: const Icon(
                          Icons.delete,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),

      floatingActionButton: FloatingActionButton(

        onPressed: () {

          Navigator.push(

            context,

            MaterialPageRoute(

              builder: (_) =>
                  const AddTaskScreen(),
            ),
          );
        },

        child: const Icon(Icons.add),
      ),
    );
  }
}