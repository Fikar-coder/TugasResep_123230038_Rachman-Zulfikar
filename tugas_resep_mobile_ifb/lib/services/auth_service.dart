import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static const String _keyUsername = 'username';
  static const String _keyPassword = 'password';
  static const String _keyLoggedIn = 'is_logged_in';
  static const String _keyCurrentUser = 'current_user';

  /// Register akun baru
  static Future<String?> register(
    String username,
    String password,
    String confirmPassword,
  ) async {
    if (username.trim().isEmpty) return 'Username tidak boleh kosong';
    if (password.length < 6) return 'Password minimal 6 karakter';
    if (password != confirmPassword) return 'Konfirmasi password tidak cocok';

    final prefs = await SharedPreferences.getInstance();

    // Cek apakah username sudah ada
    final existingUsers = prefs.getStringList('all_users') ?? [];
    if (existingUsers.contains(username.trim())) {
      return 'Username sudah terdaftar';
    }

    // Simpan akun
    await prefs.setString('user_pass_${username.trim()}', password);
    existingUsers.add(username.trim());
    await prefs.setStringList('all_users', existingUsers);

    return null; // null = sukses
  }

  /// Login dengan username & password
  static Future<String?> login(String username, String password) async {
    if (username.trim().isEmpty) return 'Username tidak boleh kosong';
    if (password.isEmpty) return 'Password tidak boleh kosong';

    final prefs = await SharedPreferences.getInstance();
    final savedPassword = prefs.getString('user_pass_${username.trim()}');

    if (savedPassword == null) return 'Akun tidak ditemukan';
    if (savedPassword != password) return 'Password salah';

    // Simpan sesi
    await prefs.setBool(_keyLoggedIn, true);
    await prefs.setString(_keyCurrentUser, username.trim());

    return null; // null = sukses
  }

  /// Logout - hapus sesi
  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyLoggedIn);
    await prefs.remove(_keyCurrentUser);
  }

  /// Cek apakah sudah login
  static Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keyLoggedIn) ?? false;
  }

  /// Ambil username saat ini
  static Future<String?> getCurrentUser() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyCurrentUser);
  }
}
