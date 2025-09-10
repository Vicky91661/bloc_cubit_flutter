import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:learning_three/Pages/home.dart';
import 'package:learning_three/state_managenment/counterCubit.dart';

void main() {
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: BlocProvider(
        create: (_)=>CounterCoubit(),
        child: const Home(),
      ),
    );
  }
}