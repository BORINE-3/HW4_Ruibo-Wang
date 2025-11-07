import 'package:flutter_bloc/flutter_bloc.dart';

abstract class AuthEvent {}

class LoginEvent extends AuthEvent {}

class LogoutEvent extends AuthEvent {}

abstract class AuthState {}

class AuthInitial extends AuthState {}

class AuthLoggedIn extends AuthState {}

class AuthLoggedOut extends AuthState {}

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc() : super(AuthLoggedOut()) {
    on<LoginEvent>((event, emit) {
      emit(AuthLoggedIn());
    });

    on<LogoutEvent>((event, emit) {
      emit(AuthLoggedOut());
    });
  }
}