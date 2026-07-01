import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'authentication_repository.dart';
import 'login_page.dart';
import 'home_page.dart';

class RootGate extends StatelessWidget {
  const RootGate({super.key});

  @override
  Widget build(BuildContext context) {
    final authRepo = context.watch<AuthRepository>();

    if (authRepo.user == null) {
      return LoginPage();
    }

    return const HomePage();
  }
}