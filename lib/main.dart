import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'repositories/hive_repository.dart';
import 'viewmodels/task_view_model.dart';
import 'views/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  final repository = HiveRepository();
  await repository.init();

  runApp(
    ChangeNotifierProvider(
      create: (_) => TaskViewModel(repository),
      child: const TodoApp(),
    ),
  );
}

class TodoApp extends StatelessWidget {
  const TodoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'To-Do',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF001F3F), // Navy
          surface: Colors.white, // White background
        ),
        textTheme: const TextTheme(
             bodyMedium: TextStyle(color: Colors.black87),
        ),
      ),
      home: const HomeScreen(),
    );
  }
}
