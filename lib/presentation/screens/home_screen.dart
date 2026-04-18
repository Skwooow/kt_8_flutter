import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/app_bloc.dart';
import '../bloc/app_event.dart';
import '../bloc/app_state.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Clean Bloc App'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => context.read<AppBloc>().add(AppReloadDataEvent()),
          ),
        ],
      ),
      body: BlocBuilder<AppBloc, AppState>(
        builder: (context, state) {
          if (state is AppInitialState) {
            context.read<AppBloc>().add(AppLoadDataEvent());
            return const Center(child: CircularProgressIndicator());
          }
          if (state is AppLoadingState) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is AppLoadedState) {
            return ListView.builder(
              itemCount: state.data.length,
              itemBuilder: (context, index) {
                return Dismissible(
                  key: Key(state.data[index].id.toString()),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    color: Colors.red,
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20),
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),
                  onDismissed: (_) {
                    context.read<AppBloc>().add(AppDeleteDataItemEvent(itemIndex: index));
                  },
                  child: ListTile(
                    title: Text(state.data[index].title),
                  ),
                );
              },
            );
          }
          return const Center(child: Text('Ошибка загрузки'));
        },
      ),
    );
  }
}