import 'package:flutter_bloc/flutter_bloc.dart';

import 'counter_event.dart';
import 'counter_state.dart';

class CounterBloc extends Bloc<CounterEvent, CounterState> {
  CounterBloc() : super(CounterState(0)) {

    // Increment
    on<Increment>((event, emit) {
      if (state.count < 10) {
        emit(CounterState(state.count + 1));
      }
    });

    // Decrement
    on<Decrement>((event, emit) {
      if (state.count > 0) {
        emit(CounterState(state.count - 1));
      }
    });

    // Reset
    on<Reset>((event, emit) {
      emit(CounterState(0));
    });
  }
}