import 'package:get/get.dart';
import '../db/db_helper.dart';
import '../models/task_model.dart';

class TaskController extends GetxController {
  var taskList = <Task>[].obs;
  var filteredTaskList = <Task>[].obs;

  var categoryList = <String>[].obs;

  var isSearching = false.obs;
  var selectedCategory = 'All'.obs;
  var selectedPriority = 'All'.obs;

  @override
  void onReady() {
    super.onReady();
    getTasks();
    loadCategories();
  }

  // ===== Tasks =====
  Future<int> addTask(Task task) async {
    int id = await DBHelper.instance.insert(task);
    getTasks();
    return id;
  }

  void getTasks() async {
    var tasks = await DBHelper.instance.query();
    taskList.assignAll(tasks.map((e) => Task.fromJson(e)).toList());
    _filterTasks();
  }

  Future<void> updateTaskInfo(Task task) async {
    await DBHelper.instance.updateTask(task);
    getTasks();
  }

  Future<void> delete(Task task) async {
    await DBHelper.instance.delete(task);
    getTasks();
  }

  Future<void> markTaskCompleted(int id) async {
    await DBHelper.instance.updateCompleted(id);
    getTasks();
  }

  // ===== Categories =====
  Future<void> loadCategories() async {
    var data = await DBHelper.instance.getCategories();
    categoryList.assignAll(data.map((c) => c['name'] as String).toList());
  }

  Future<void> addNewCategory(String name) async {
    await DBHelper.instance.insertCategory(name);
    await loadCategories();
  }

  // ===== Search & Filter =====
  void searchTasks(String keyword) {
    if (keyword.isEmpty) {
      isSearching.value = false;
      filteredTaskList.clear();
    } else {
      isSearching.value = true;
      filteredTaskList.value = taskList
          .where((task) =>
              task.title!.toLowerCase().contains(keyword.toLowerCase()))
          .toList();
    }
  }

  void updateCategory(String category) {
    selectedCategory.value = category;
    _filterTasks();
  }

  void updatePriority(String priority) {
    selectedPriority.value = priority;
    _filterTasks();
  }

  void _filterTasks() {
    filteredTaskList.value = taskList.where((task) {
      bool matchesCategory = selectedCategory.value == 'All' ||
          task.category == selectedCategory.value;
      bool matchesPriority = selectedPriority.value == 'All' ||
          task.priority == selectedPriority.value;
      return matchesCategory && matchesPriority;
    }).toList();
  }
}