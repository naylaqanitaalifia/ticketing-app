import 'package:flutter/material.dart';
import 'package:ticket_app/landing_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp( // bisa setting title
      title: 'Ticket App',
      debugShowCheckedModeBanner: false, // biar gada tulisan debug
      home: LandingPage(),
    );
  }
}