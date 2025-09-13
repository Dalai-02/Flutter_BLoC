import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'counter/counter_bloc.dart';
import 'counter/counter_event.dart';
import 'counter/counter_state.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BloC Counter',
      debugShowCheckedModeBanner: false,
      home: BlocProvider(
        create: (_) => CounterBloc(),
        child: const CounterPage(),
      ),
    );
  }
}

class CounterPage extends StatelessWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Counter con BLoC'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Center(
        child: BlocBuilder<CounterBloc, CounterState>(
          builder: (context, state) {
            return AnimatedContainer(
              duration: const Duration(milliseconds: 500),
              color: state.isAlternateMode ? Colors.green[100] : Colors.blue[100],
              width: double.infinity,
              height: double.infinity,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (!state.isAlternateMode) ...[
                    Text(
                      '${state.counter}',
                      style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Botón de incrementar
                        ElevatedButton.icon(
                          onPressed: () => context.read<CounterBloc>().add(CounterIncremented()),
                          icon: const Icon(Icons.add),
                          label: const Text("Incrementar"),
                        ),
                        if (state.showPlusSign)
                          const Padding(
                            padding: EdgeInsets.only(left: 8.0),
                            child: Text(
                              "+",
                              style: TextStyle(fontSize: 32, color: Colors.green),
                            ),
                          ),
                        const SizedBox(width: 20),
                        // Botón de decrementar
                        ElevatedButton.icon(
                          onPressed: () => context.read<CounterBloc>().add(CounterDecremented()),
                          icon: const Icon(Icons.remove),
                          label: const Text("Decrementar"),
                        ),
                        if (state.showMinusSign)
                          const Padding(
                            padding: EdgeInsets.only(left: 8.0),
                            child: Text(
                              "–",
                              style: TextStyle(fontSize: 32, color: Colors.red),
                            ),
                          ),
                      ],
                    ),
                  ] else ...[
                    const Text(
                      "Modo alterno activado",
                      style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                    ),
                  ],
                  const SizedBox(height: 40),
                  ElevatedButton(
                    onPressed: () => context.read<CounterBloc>().add(CounterPressed()),
                    child: const Text("Cambiar de estado"),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
