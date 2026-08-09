import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/counter_bloc.dart';
import '../bloc/counter_event.dart';
import '../bloc/counter_state.dart';

class CounterScreen extends StatelessWidget {
  const CounterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('BLoC Counter App'),
        centerTitle: true,
      ),

      body: BlocConsumer<CounterBloc, CounterState>(
        listener: (context, state) {
          // Reset झाल्यावर SnackBar
        },

        builder: (context, state) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                const Text(
                  'Counter Value',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),

                Text(
                  '${state.count}',
                  style: const TextStyle(
                    fontSize: 60,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 15),

                if (state.count == 10)
                  const Text(
                    'Maximum limit reached',
                    style: TextStyle(
                      color: Colors.red,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                const SizedBox(height: 30),

                // Increment Button
                ElevatedButton(
                  onPressed: state.count < 10
                      ? () {
                          context
                              .read<CounterBloc>()
                              .add(Increment());
                        }
                      : () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Maximum limit reached'),
                            ),
                          );
                        },
                  child: const Text('➕ Increment'),
                ),

                const SizedBox(height: 10),

                // Decrement Button
                ElevatedButton(
                  onPressed: state.count > 0
                      ? () {
                          context
                              .read<CounterBloc>()
                              .add(Decrement());
                        }
                      : null,
                  child: const Text('➖ Decrement'),
                ),

                const SizedBox(height: 10),

                // Reset Button
                ElevatedButton(
                  onPressed: () {
                    context
                        .read<CounterBloc>()
                        .add(Reset());

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Counter Reset'),
                      ),
                    );
                  },
                  child: const Text('🔄 Reset'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}