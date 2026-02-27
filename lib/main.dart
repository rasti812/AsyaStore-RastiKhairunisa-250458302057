import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'firebase_options.dart';
import 'app/modules/login/controllers/auth_controller.dart';
import 'app/modules/home/views/home_view.dart';
import 'app/modules/login/views/login_view.dart';
import 'app/modules/login/views/verify_email_view.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  final authController = AuthController();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Asya Store',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      home: StreamBuilder<User?>(
        stream: authController.streamAuthStatus,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }

          if (snapshot.hasData) {
            if (snapshot.data!.emailVerified == true) {
              return const HomeView();
            } else {
              return const VerifyEmailView();
            }
          }

          return const LoginView();
        },
      ),
    );
  }
}
