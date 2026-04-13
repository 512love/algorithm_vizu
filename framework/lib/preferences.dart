import 'package:flutter_riverpod/legacy.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemePreference extends StateNotifier<bool> {
  ThemePreference() : super(false) {
    _loadThemePreference();
  }
  void _loadThemePreference() async {
    final prefs = await SharedPreferences.getInstance();
    state = prefs.getBool("darktheme") ?? false;
  }

  void toggleTheme() async {
    final prefs = await SharedPreferences.getInstance();
    state = !state;
    await prefs.setBool("darktheme", state);
  }
}

final themeProvider = StateNotifierProvider.autoDispose<ThemePreference, bool>((ref) {
  return ThemePreference();
});