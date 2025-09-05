import 'package:counter_app_cis_training/counter/control/counter_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ResetCounter extends StatelessWidget {
  const ResetCounter({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Reset Counter"),
        leading: BackButton(),
      ),
      body: BlocBuilder<CounterBloc, CounterState>(
        builder: (context, state) {
          final bloc= BlocProvider.of<CounterBloc>(context);
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              spacing: 12,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ElevatedButton(onPressed: () {
                  bloc.add(ResetCounter() as CounterEvents);
                }, child: Icon(Icons.restart_alt_sharp)),
              ],
            ),
          );
        },
      ),
    );
  }
}
