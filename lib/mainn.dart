import 'package:flutter/material.dart';

void main() => runApp(MaterialApp(
  home: Scaffold(
    appBar: AppBar(
      backgroundColor: Colors.amber,
      title: Text('Task-2'),
    ),
    body: Center(
     child: Text(
       'Habis tugas langsung pulang',
     textAlign: TextAlign.center,
     style: TextStyle(
       fontSize: 32,
       color: Colors.pink,
       letterSpacing: 3,
       fontWeight: FontWeight.bold,
     ) ,
     ),
    ),
    floatingActionButton: FloatingActionButton(
      backgroundColor: Colors.amber,
      onPressed: () {},
      child: const Icon(Icons.add),
    ),
  ),
));
