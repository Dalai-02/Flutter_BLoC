import 'package:flutter_bloc/flutter_bloc.dart';
import 'counter_event.dart';
import 'counter_state.dart';

class CounterBloc extends Bloc<CounterEvent, CounterState> {
  CounterBloc() : super(CounterState(counter: 0)) {
    on<CounterPressed>((event, emit) {
      // Alterna entre azul y verde
      emit(state.copyWith(isAlternateMode: !state.isAlternateMode));
    });

    on<CounterIncremented>((event, emit) async {
      emit(state.copyWith(
        counter: state.counter + 1,
        showPlusSign: true,
        showMinusSign: false,
      ));
      await Future.delayed(const Duration(seconds: 1));
      emit(state.copyWith(showPlusSign: false));
    });

    on<CounterDecremented>((event, emit) async {
      emit(state.copyWith(
        counter: state.counter - 1,
        showMinusSign: true,
        showPlusSign: false,
      ));
      await Future.delayed(const Duration(seconds: 1));
      emit(state.copyWith(showMinusSign: false));
    });
  }
}
