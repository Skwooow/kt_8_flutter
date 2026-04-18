import '../../domain/entities/item_entity.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repositories/app_repository.dart';
import '../bloc/app_event.dart';
import '../bloc/app_state.dart';

class AppBloc extends Bloc<AppEvent, AppState> {
  final AppRepository _repository = AppRepository();

  AppBloc() : super(AppInitialState()) {
    on<AppLoadDataEvent>(_onLoadData);
    on<AppReloadDataEvent>(_onReloadData);
    on<AppDeleteDataItemEvent>(_onDeleteItem);
  }

  Future<void> _onLoadData(AppLoadDataEvent event, Emitter<AppState> emit) async {
    emit(AppLoadingState());
    try {
      final data = await _repository.fetchData();
      emit(AppLoadedState(data: data));
    } catch (e) {
      emit(AppLoadedState(data: [])); // или error state
    }
  }

  Future<void> _onReloadData(AppReloadDataEvent event, Emitter<AppState> emit) async {
  emit(AppLoadingState());
  try {
    final data = await _repository.fetchData();
    emit(AppLoadedState(data: data));
  } catch (e) {
    final currentData = state is AppLoadedState ? (state as AppLoadedState).data : <ItemEntity>[];
    emit(AppLoadedState(data: currentData));
  }
}

  Future<void> _onDeleteItem(AppDeleteDataItemEvent event, Emitter<AppState> emit) async {
    if (state is! AppLoadedState) return;
    final currentState = state as AppLoadedState;
    final newData = List<ItemEntity>.from(currentState.data)..removeAt(event.itemIndex);
    emit(AppDeleteLoadingState(data: newData));
    // В реальном приложении здесь был бы вызов API для удаления
    emit(AppLoadedState(data: newData));
  }
}