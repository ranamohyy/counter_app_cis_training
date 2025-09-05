import 'package:counter_app_cis_training/counter/control/counter_bloc.dart';
import 'package:counter_app_cis_training/counter/reset_counter.dart'as widget ;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddMinusCounter extends StatelessWidget {
  const AddMinusCounter({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Add and Minus Counter"),
        leading: BackButton(),
      ),
      body: BlocBuilder<CounterBloc, CounterState>(
        builder: (context, state) {
          final bloc = BlocProvider.of<CounterBloc>(context);
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              spacing: 12,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ElevatedButton(
                    onPressed: () {
                      bloc.add(AddCounter());
                    },
                    child: Icon(Icons.add)),
                ElevatedButton(
                    onPressed: () {
                      bloc.add(MinusCounter());
                    },
                    child: Icon(Icons.remove)),
                ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>widget.ResetCounter(),
                          ));
                    },
                    child: Icon(Icons.arrow_forward_ios_rounded)),
              ],
            ),
          );
        },
      ),
    );
  }
}
