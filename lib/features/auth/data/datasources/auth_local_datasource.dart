import '../../../../core/errors/exceptions.dart';
import '../models/user_model.dart';

abstract class AuthLocalDataSource {
  Future<UserModel> login({
    required String email,
    required String password,
  });

  Future<UserModel> register({
    required String name,
    required String email,
    required String password,
  });

  Future<void> recoverPassword({
    required String email,
  });
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  // In-memory list to store mock registered users.
  // Pre-populate with one default user for convenience.
  final List<Map<String, String>> _mockUsers = [
    {
      'id': '1',
      'name': 'Usuario Admin',
      'email': 'admin@usermaster.com',
      'password': 'password123',
    }
  ];

  @override
  Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 1500));

    final userMap = _mockUsers.firstWhere(
      (user) => user['email'] == email.trim().toLowerCase(),
      orElse: () => throw AuthException('El usuario no existe'),
    );

    if (userMap['password'] != password) {
      throw AuthException('Contraseña incorrecta');
    }

    return UserModel(
      id: userMap['id']!,
      name: userMap['name']!,
      email: userMap['email']!,
    );
  }

  @override
  Future<UserModel> register({
    required String name,
    required String email,
    required String password,
  }) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 1500));

    final exists = _mockUsers.any(
      (user) => user['email'] == email.trim().toLowerCase(),
    );

    if (exists) {
      throw AuthException('El correo ya se encuentra registrado');
    }

    final newId = (_mockUsers.length + 1).toString();
    final newUserData = {
      'id': newId,
      'name': name.trim(),
      'email': email.trim().toLowerCase(),
      'password': password,
    };

    _mockUsers.add(newUserData);

    return UserModel(
      id: newId,
      name: name.trim(),
      email: email.trim().toLowerCase(),
    );
  }

  @override
  Future<void> recoverPassword({required String email}) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 1500));

    final exists = _mockUsers.any(
      (user) => user['email'] == email.trim().toLowerCase(),
    );

    if (!exists) {
      throw AuthException('El correo electrónico no está registrado');
    }

    // Success simulation
    return;
  }
}
