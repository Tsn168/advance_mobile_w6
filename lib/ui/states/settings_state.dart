import 'package:flutter/widgets.dart';

import '../../data/repositories/AppSettingsRepository.dart';
import '../../model/settings/app_settings.dart';

class AppSettingsState extends ChangeNotifier {
  final AppSettingsRepository _repository;
  late AppSettings _appSettings;

  AppSettingsState({required AppSettingsRepository repository})
    : _repository = repository;

  AppSettings get appSettings => _appSettings;

  Future<void> init() async {
    _appSettings = await _repository.load();
    notifyListeners();
  }

  ThemeColor get theme => _appSettings.themeColor;

  Future<void> changeTheme(ThemeColor themeColor) async {
    _appSettings = _appSettings.copyWith(themeColor: themeColor);
    await _repository.save(_appSettings);
    notifyListeners();
  }
}
