import 'package:dio/dio.dart';
import '../../core/constants.dart';
import '../../domain/entities/item_entity.dart';

class AppRepository {
  final Dio _dio = Dio();

  Future<List<ItemEntity>> fetchData() async {
  final response = await _dio.get('${Constants.baseUrl}/posts?_limit=10');
  final data = (response.data as List)
      .map((e) => ItemEntity(id: e['id'], title: e['title']))
      .toList();
  
  // элемент для тестирования, что все обновляется
  data.add(ItemEntity(
    id: DateTime.now().millisecondsSinceEpoch,
    title: 'Обновлено ${DateTime.now().millisecondsSinceEpoch}',
  ));
  
  return data;
  }
}