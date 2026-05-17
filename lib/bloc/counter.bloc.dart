import 'package:flutter_bloc/flutter_bloc.dart';

abstract class CounterEvent {}

class IncrementCounterEvent extends CounterEvent {}

class DecrementCounterEvent extends CounterEvent {}

class CounterState {
  final int counter;

  CounterState(this.counter);


}

class InitState extends CounterState {
  InitState():super(5);
}

class CounterBloc extends Bloc<CounterEvent, CounterState> {
  CounterBloc() : super(InitState()) {
    on<IncrementCounterEvent>((event, emit) {
      emit(CounterState(state.counter + 1));
    });
    on<DecrementCounterEvent>((event, emit) {
      emit(CounterState(state.counter - 1));
    });
  }
}