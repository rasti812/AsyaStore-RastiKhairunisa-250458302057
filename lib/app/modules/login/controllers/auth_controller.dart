import 'package:firebase_auth/firebase_auth.dart';

class AuthController {
  FirebaseAuth auth = FirebaseAuth.instance;

  Stream<User?> get streamAuthStatus => auth.userChanges();
  Future<void> login(String email, String password) async {
    try {
      await auth.signInWithEmailAndPassword(email: email, password: password);
      print('Login Berhasil! Selamat datang.');
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        print('Email tidak ditemukan di database.');
      } else if (e.code == 'wrong-password') {
        print('Password yang Anda masukkan salah.');
      }
    } catch (e) {
      print('Terjadi kesalahan: $e');
    }
  }

  void logout() async {
    await auth.signOut();
    print('Berhasil Logout.');
  }

  Future<void> register(String email, String password) async {
    try {
      UserCredential myUser = await auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      await myUser.user!.sendEmailVerification();

      print('Register Berhasil! Silakan cek email Anda untuk verifikasi.');
    } on FirebaseAuthException catch (e) {
      print('Terjadi kesalahan: ${e.code}');
    }
  }

  Future<void> resendEmailVerification() async {
    try {
      User? currentUser = auth.currentUser;

      if (currentUser != null && !currentUser.emailVerified) {
        await currentUser.sendEmailVerification();
        print('Email verifikasi telah dikirim ulang!');
      }
    } catch (e) {
      print('Gagal mengirim ulang email: $e');
    }
  }

  Future<bool> checkEmailVerified() async {
    User? currentUser = auth.currentUser;
    if (currentUser != null) {
      await currentUser.reload();
      if (currentUser.emailVerified) {
        print('Email sudah terverifikasi. Boleh masuk Home.');
        return true;
      } else {
        print('Email belum terverifikasi.');
        return false;
      }
    }
    return false;
  }

  Future<void> resetPassword(String email) async {
    if (email.isNotEmpty) {
      try {
        await auth.sendPasswordResetEmail(email: email);

        print('Berhasil! Link reset password telah dikirim ke $email.');
        print('Silakan cek inbox atau folder spam Anda.');
      } on FirebaseAuthException catch (e) {
        if (e.code == 'user-not-found') {
          print('Error: Email tidak terdaftar di sistem kami.');
        } else if (e.code == 'invalid-email') {
          print('Error: Format email yang Anda masukkan salah.');
        } else {
          print('Terjadi kesalahan: ${e.message}');
        }
      } catch (e) {
        print('Terjadi kesalahan sistem: $e');
      }
    } else {
      print('Email tidak boleh kosong!');
    }
  }
}
