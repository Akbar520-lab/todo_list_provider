// test/todo_item_test.dart

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:todo_list_provider/models/todo.dart';
import 'package:todo_list_provider/providers/todo_provider.dart';
import 'package:todo_list_provider/widgets/todo_item.dart';

void main() {
  testWidgets('TodoItem displays todo title', (WidgetTester tester) async {
    final todo = Todo(
      id: '1',
      title: 'Test Todo',
      isCompleted: false,
    );

    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => TodoProvider(),
        child: MaterialApp(
          home: Scaffold(
            body: TodoItem(todo: todo),
          ),
        ),
      ),
    );

    expect(find.text('Test Todo'), findsOneWidget);
  });
}