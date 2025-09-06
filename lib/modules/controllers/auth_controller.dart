
import '../auth/models/user_model.dart';

class AuthController {
  // Fake DB (replace with API later)
  final List<UserModel> _users = [];

  void signUp(UserModel user) {
    _users.add(user);
    print("User Registered: ${user.email}");
  }

  bool login(String email, String password) {
    try {
      final user = _users.firstWhere(
            (u) => u.email == email && u.password == password,
      );
      print("Login successful: ${user.email}");
      return true;
    } catch (e) {
      print("Login failed");
      return false;
    }
  }

  bool loginWithOtp(String whatsapp) {
    final exists = _users.any((u) => u.whatsapp == whatsapp);
    if (exists) {
      print("OTP sent to $whatsapp");
      return true;
    }
    return false;
  }
}
