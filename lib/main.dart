import 'package:flutter/material.dart';
import 'package:peticiones_post/screens/user_list_screen.dart';
import 'package:peticiones_post/screens/create_user_screen.dart';

void main() {
  runApp(const MyApp());
}

//App gestión de usuarios

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Gestión de usuarios',
      theme: ThemeData(primarySwatch: Colors.blue),
      initialRoute: '/',
      routes: {
        '/': (context) => const UserListScreen(),
        '/create_user': (context) => const CreateUserScreen(),
      },
    );
  }
}
