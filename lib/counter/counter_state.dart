import 'package:flutter/material.dart';

class CounterState {
  final int counter;
  final bool showPlusSign;
  final bool showMinusSign;
  final bool isAlternateMode; // Para cambiar de azul a verde

  CounterState({
    required this.counter,
    this.showPlusSign = false,
    this.showMinusSign = false,
    this.isAlternateMode = false,
  });

  CounterState copyWith({
    int? counter,
    bool? showPlusSign,
    bool? showMinusSign,
    bool? isAlternateMode,
  }) {
    return CounterState(
      counter: counter ?? this.counter,
      showPlusSign: showPlusSign ?? this.showPlusSign,
      showMinusSign: showMinusSign ?? this.showMinusSign,
      isAlternateMode: isAlternateMode ?? this.isAlternateMode,
    );
  }
}
