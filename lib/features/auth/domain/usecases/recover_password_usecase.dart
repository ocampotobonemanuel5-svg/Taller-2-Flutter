import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/errors/failures.dart';
import '../repositories/auth_repository.dart';

class RecoverPasswordUseCase extends Equatable {
  final AuthRepository repository;

  const RecoverPasswordUseCase(this.repository);

  Future<Either<Failure, Unit>> call(RecoverPasswordParams params) async {
    return await repository.recoverPassword(
      email: params.email,
    );
  }

  @override
  List<Object?> get props => [repository];
}

class RecoverPasswordParams extends Equatable {
  final String email;

  const RecoverPasswordParams({
    required this.email,
  });

  @override
  List<Object?> get props => [email];
}
