import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dio/dio.dart';
import 'user_state.dart';
import '../../../models/user.dart';

class UserController extends Cubit<UserState> {
  
  final Dio _dio = Dio();

  UserController() : super(UserInitial());

  Future<void> fetchTopUsers() async {
    try {
      emit(UserLoading());

      // 2. Call API
      final response = await _dio.get(
        'https://api.stackexchange.com/2.2/users?site=stackoverflow&page=1&pagesize=10',

      );

      // 3. Handle Response
      if (response.statusCode == 200) {
        final Map<String, dynamic> data = response.data;
        final List<dynamic> items = data['items'];
        
        final users = items.map((json) => User.fromJson(json)).toList();

        emit(UserLoaded(users)); 
      } else {
        emit(UserError('Error: ${response.statusCode}'));
      }

    } catch (e) {
      emit(UserError('Error: $e'));
    }
  }
}