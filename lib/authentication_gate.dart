import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'authentication_repository.dart';
import 'home_page.dart';
import 'login_page.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    final authRepo = context.watch<AuthRepository>();
    final user = authRepo.user;

    if (user == null) {
      return LoginPage();
    } else {
      return const HomePage();
    }
  }
}