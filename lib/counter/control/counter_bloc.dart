import 'package:flutter_bloc/flutter_bloc.dart';
part 'counter_event.dart';
part 'counter_state.dart';

class CounterBloc extends Bloc<CounterEvents, CounterState> {
  CounterBloc() : super(CounterState(0)) {
    on<AddCounter>((event, emit) {
      emit(CounterState(state.counter + 1));
    });

    on<MinusCounter>((event, emit) {
      emit(CounterState(state.counter - 1));
    });
    on<ResetCounter>((event, emit) {
      emit(CounterState(0));
    });

  }
}
