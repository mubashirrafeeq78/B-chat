// main.dart کا ضروری کوڈ

import 'package:flutter/material.dart';
// 🚨 یہاں پہلی اسکرین کو امپورٹ کریں 🚨
import 'mobile_number_screen.dart'; 

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: MobileNumberScreen(),
      title: 'Quick Chat App',
      debugShowCheckedModeBanner: false, 
    );
  }
}
