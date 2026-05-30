import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/task_provider.dart';

class AddTaskScreen extends StatefulWidget {

  const AddTaskScreen({super.key});

  @override
  State<AddTaskScreen> createState() =>
      _AddTaskScreenState();
}

class _AddTaskScreenState
    extends State<AddTaskScreen> {

  final controller =
      TextEditingController();

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Add Task"),
      ),

      body: Padding(

        padding: const EdgeInsets.all(16),

        child: Consumer<TaskProvider>(

          builder: (context, provider, child) {

            return Column(

              children: [

                TextField(
                  controller: controller,
                  decoration: const InputDecoration(
                    hintText: "Enter task",
                  ),
                ),

                const SizedBox(height: 20),

                if(provider.error != null)

                  Text(
                    provider.error!,
                    style: const TextStyle(
                      color: Colors.red,
                    ),
                  ),

                const SizedBox(height: 20),

                provider.isLoading

                    ? const CircularProgressIndicator()

                    : ElevatedButton(

                        onPressed: () async {

                          await Provider.of<TaskProvider>(
                            context,
                            listen: false,
                          ).addTask(
                            controller.text,
                          );

                          if(provider.error == null){

                            Navigator.pop(
                              // ignore: use_build_context_synchronously
                              context,
                            );
                          }
                        },

                        child: const Text(
                          "Add Task",
                        ),
                      ),
              ],
            );
          },
        ),
      ),
    );
  }
}