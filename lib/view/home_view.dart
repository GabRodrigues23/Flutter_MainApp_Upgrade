import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:main/viewmodel/counter_viewmodel.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.read<CounterViewModel>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Counter MVVM'),
        actions: [
          Consumer<CounterViewModel>(
            builder: (context, vm, child) {
              return IconButton(
                icon: Icon(vm.isDarkTheme ? Icons.light_mode : Icons.dark_mode),
                onPressed: vm.toggleTheme,
              );
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('O valor atual do contador é:'),
            Consumer<CounterViewModel>(
              builder: (context, viewModel, child) {
                return Text(
                  'Contador: ${viewModel.count}',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    fontSize: 48,
                  ),
                );
              },
            ),
          ],
        ),
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            onPressed: viewModel.decrement,
            tooltip: 'Decrementar Contador',
            child: const Icon(Icons.minimize),
          ),
          const SizedBox(width: 10),
          FloatingActionButton(
            onPressed: viewModel.increment,
            tooltip: 'Incrementar Contador',
            child: const Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}
