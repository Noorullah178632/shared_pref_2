import 'package:flutter/material.dart';
import 'package:shared_preference/detail_screen.dart';
import 'package:shared_preference/login_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  var prefs = await SharedPreferences.getInstance();
  var name = prefs.getString("name");

  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: name == null ? LoginScreen() : DetailScreen(),
    ),
  );
}
