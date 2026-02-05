import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static StorageService? _instance;

  static StorageService get instance {
    _instance ??= StorageService._();
    return _instance!;
  }

  StorageService._();

  late SharedPreferences _prefs;

  bool _initialized=false;

  Future<void> init() async {
    if(_initialized) return;
    _prefs = await SharedPreferences.getInstance();
    _initialized = true;
  }


  static const String _keyOnboardingComplete='onboarding_complete';

  bool get isOnboardingComplete{
    return _prefs.getBool(_keyOnboardingComplete) ?? false;
  }
}
