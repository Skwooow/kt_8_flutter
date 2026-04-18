abstract class AppEvent {}

class AppLoadDataEvent extends AppEvent {}

class AppReloadDataEvent extends AppEvent {}

class AppDeleteDataItemEvent extends AppEvent {
  final int itemIndex;
  AppDeleteDataItemEvent({required this.itemIndex});
}