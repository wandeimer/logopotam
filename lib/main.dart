import 'package:flutter/material.dart';
import 'package:pipes/presentation/screens/home_screen.dart';

import 'domain/di/setup_di.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await setupDI();
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    ),
  );
}
