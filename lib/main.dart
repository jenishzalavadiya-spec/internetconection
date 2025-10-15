import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:internet_conection/internet_connectivity_bloc.dart';
import 'package:internet_conection/routs_screen.dart';

class Internet extends StatefulWidget {
  const Internet({super.key});

  @override
  State<Internet> createState() => _InternetState();
}

void main() {
  runApp(
    BlocProvider(
      create: (context) => InternetConnectivityBloc(),
      child: MaterialApp(home: RoutsScreen()),
    ),
  );
}

class _InternetState extends State<Internet> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Home screen'),
        centerTitle: true,
        backgroundColor: Colors.deepPurpleAccent.shade100,
      ),
      body: Container(),
    );
  }
}
