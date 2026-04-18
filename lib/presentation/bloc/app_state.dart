import 'package:equatable/equatable.dart';
import '../../domain/entities/item_entity.dart';

abstract class AppState extends Equatable {
  const AppState();
}

class AppInitialState extends AppState {
  @override
  List<Object?> get props => [];
}

class AppLoadingState extends AppState {
  @override
  List<Object?> get props => [];
}

class AppLoadedState extends AppState {
  final List<ItemEntity> data;
  const AppLoadedState({required this.data});
  @override
  List<Object?> get props => [data];
}

class AppDeleteLoadingState extends AppLoadedState {
  const AppDeleteLoadingState({required super.data});
  @override
  List<Object?> get props => [data];
}