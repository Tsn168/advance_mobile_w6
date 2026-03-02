import 'package:w6/model/settings/app_settings.dart';
import 'AppSettingsRepository.dart';

class AppSettingsRepositoryMock implements AppSettingsRepository {
  @override
  Future<AppSettings> load() async {
    return AppSettings(themeColor: ThemeColor.blue);
  }

  @override
  Future<void> save(AppSettings settings) async {
    print('Settings saved: $settings');
  }
}
