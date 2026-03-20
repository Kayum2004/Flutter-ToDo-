import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/task_model.dart';
import '../viewmodels/task_view_model.dart';

class AddTaskSheet extends StatefulWidget {
  final Task? taskToEdit;

  const AddTaskSheet({super.key, this.taskToEdit});

  @override
  State<AddTaskSheet> createState() => _AddTaskSheetState();
}

class _AddTaskSheetState extends State<AddTaskSheet> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.taskToEdit?.title ?? '');
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _saveTask() {
    final title = _controller.text.trim();
    if (title.isEmpty) return;

    final viewModel = Provider.of<TaskViewModel>(context, listen: false);

    if (widget.taskToEdit != null) {
      viewModel.editTask(widget.taskToEdit!, title);
    } else {
      final id = DateTime.now().millisecondsSinceEpoch.toString();
      viewModel.addTask(id, title);
    }
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    // Adding padding for the keyboard
    final bottomPadding = MediaQuery.of(context).viewInsets.bottom;
    
    return Padding(
      padding: EdgeInsets.only(
        bottom: bottomPadding,
        left: 24,
        right: 24,
        top: 24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            widget.taskToEdit == null ? 'New Task' : 'Edit Task',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF001F3F), // Navy
                ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _controller,
            autofocus: true,
            decoration: InputDecoration(
              hintText: 'What needs to be done?',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Color(0xFF001F3F), width: 2),
              ),
            ),
            onSubmitted: (_) => _saveTask(),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF001F3F),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onPressed: _saveTask,
            child: Text(widget.taskToEdit == null ? 'Add Task' : 'Save Changes'),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
