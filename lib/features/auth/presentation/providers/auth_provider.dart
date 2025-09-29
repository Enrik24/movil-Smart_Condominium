import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/datasources/auth_remote_datasource.dart';
import '../../data/models/auth_response_model.dart';

final authRemoteDataSourceProvider = Provider((ref) => AuthRemoteDataSource());

final authProvider = StateNotifierProvider<AuthNotifier, AsyncValue<AuthResponseModel?>>((ref) {
  return AuthNotifier(ref.read(authRemoteDataSourceProvider));
});

class AuthNotifier extends StateNotifier<AsyncValue<AuthResponseModel?>> {
  final AuthRemoteDataSource _dataSource;

  AuthNotifier(this._dataSource) : super(const AsyncValue.data(null));

  Future<void> login(String email, String password) async {
    state = const AsyncValue.loading();
    try {
      final response = await _dataSource.login(email, password);
      state = AsyncValue.data(response);
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }

  Future<void> register(String name, String email, String password) async {
    state = const AsyncValue.loading();
    try {
      final response = await _dataSource.register(name, email, password);
      state = AsyncValue.data(response);
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }
}