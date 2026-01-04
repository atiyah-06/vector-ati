import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Only ViewModel that needs Provider
import '../view_models/home_view_model.dart';

// Models (your "views")
import '../Models/login_model.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => HomeViewModel(),
      child: MaterialApp(
        title: 'Vector',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        // Starting page of your app
        home: const LoginView(),
      ),
    );
  }
}

