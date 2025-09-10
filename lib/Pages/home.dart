import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:learning_three/state_managenment/counterCubit.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  
  @override
  Widget build(BuildContext context) {
    final counterCoubit = BlocProvider.of<CounterCoubit>(context);
    return BlocBuilder<CounterCoubit,int>(
      bloc: counterCoubit,
      builder: (context,counter) {
        return Scaffold(
          appBar:AppBar(
            title: const Text('Home'),
          ),
          body: Center(
            child: Container(
              height: double.infinity,
              width: double.infinity,
              color: Colors.green,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(counterCoubit.state.toString()),
                  const SizedBox(height: 10.0,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton(
                        onPressed: (){
                          counterCoubit.increment();
                        }, 
                        child: const Text('+')
                      ),
                      const SizedBox(width: 20.0,),
                      ElevatedButton(
                        onPressed: (){
                          counterCoubit.decrement();
                        }, 
                        child: const Text('-')
                      )
                    ],
                  )
                  
                ],
              ),
            ),
          ),
        );
      }
    );
  }
}