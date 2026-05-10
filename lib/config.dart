import 'package:flutter_dotenv/flutter_dotenv.dart';

/// 앱 설정. URL · 토큰은 `.env` 로만 관리.
class Config {
  static String get webAppUrl => dotenv.env['WEB_APP_URL'] ?? '';
  static String get secretToken => dotenv.env['SECRET_TOKEN'] ?? '';
}
