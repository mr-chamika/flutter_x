import 'package:flutter/material.dart';
import 'package:identity/pages/change_location.dart';
import 'package:identity/pages/home.dart';
import 'package:identity/pages/loading.dart';
import 'package:identity/components/Register.dart';

void main() {
  runApp(
    MaterialApp(
      initialRoute: '/home',
      routes: {
        '/': (context) => (Loading()),
        '/home': (context) => (Home()),
        '/location': (context) => (ChangeLocation()),
        '/form': (context) => (Register()),
      },
    ),
  );
}
