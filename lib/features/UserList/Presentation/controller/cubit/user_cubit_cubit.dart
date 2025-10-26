import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dio/dio.dart';
import 'package:user_list/features/UserList/Presentation/controller/cubit/User_List_Model.dart';
import 'package:user_list/features/UserList/Presentation/controller/cubit/user_cubit_state.dart';

class UsersCubit extends Cubit<UsersState> {
  UsersCubit() : super(UsersInitial());

  Future<void> fetchUsers() async {
    emit(UsersLoading());
    try {
      final response = await Dio().get(
        "https://jsonplaceholder.typicode.com/users",
      );
      final data = response.data as List;
      final users = data.map((e) => UserModel.fromJson(e)).toList();
      emit(UsersSuccess(users));
    } catch (e) {
      emit(UsersFailure(e.toString()));
    }
  }
}
