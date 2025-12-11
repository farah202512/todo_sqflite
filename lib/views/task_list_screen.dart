import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/task_controller.dart';
import '../../models/task_model.dart';
import '../../utils/theme.dart';
import '../../views/add_task_screen.dart';
import '../../views/task_detail_screen.dart';

class TaskListScreen extends StatelessWidget {
  final TaskController _taskController = Get.find<TaskController>();

  TaskListScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // تحميل المهام عند فتح الشاشة
    _taskController.getTasks();

    return Scaffold(
      backgroundColor: context.theme.scaffoldBackgroundColor,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: context.theme.scaffoldBackgroundColor,
        title: Text("All Tasks", style: headingStyle),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              Get.to(() => AddTaskScreen());
            },
            icon: Icon(
              Icons.add,
              color: Get.isDarkMode ? Colors.white : Colors.black,
            ),
          ),
        ],
      ),
      body: Obx(() {
        if (_taskController.taskList.isEmpty) {
          return Center(child: Text("No tasks yet", style: subTitleStyle));
        } else {
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: _taskController.taskList.length,
            itemBuilder: (context, index) {
              Task task = _taskController.taskList[index];
              return GestureDetector(
                onTap: () {
                  Get.to(() => TaskDetailScreen(task: task));
                },
                child: Card(
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    title: Text(task.title ?? "", style: titleStyle),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 4),
                        Text(
                          "Category: ${task.category ?? ""}",
                          style: subTitleStyle,
                        ),
                        Text(
                          "Due: ${task.dueDate ?? ""}",
                          style: subTitleStyle,
                        ),
                      ],
                    ),
                    trailing: Icon(
                      task.isCompleted == 1
                          ? Icons.check_circle
                          : Icons.circle_outlined,
                      color: task.isCompleted == 1 ? Colors.green : Colors.grey,
                    ),
                  ),
                ),
              );
            },
          );
        }
      }),
    );
  }
}
