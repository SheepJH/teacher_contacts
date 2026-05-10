import 'dart:convert';
import 'package:http/http.dart' as http;
import 'config.dart';
import 'student.dart';

class ApiService {
  static Future<List<Student>> fetchStudents() async {
    if (Config.webAppUrl.isEmpty) {
      throw Exception('Web App URL 이 비어 있습니다. .env 파일을 확인하세요.');
    }
    final uri = Uri.parse(Config.webAppUrl).replace(queryParameters: {
      'token': Config.secretToken,
    });
    final response = await http.get(uri).timeout(const Duration(seconds: 15));

    if (response.statusCode != 200) {
      throw Exception('서버 응답 오류 (코드 ${response.statusCode})');
    }

    final dynamic decoded;
    try {
      decoded = jsonDecode(response.body);
    } catch (_) {
      throw Exception('서버 응답을 해석할 수 없습니다');
    }

    if (decoded is Map && decoded['error'] == 'denied') {
      throw Exception('인증 실패: SECRET 토큰을 확인하세요');
    }
    if (decoded is! List) {
      throw Exception('예상치 못한 응답 형식입니다');
    }
    if (decoded.isEmpty) return [];

    // 첫 행은 헤더라서 스킵, 이름 빈 행 제외
    final students = decoded
        .skip(1)
        .whereType<List>()
        .map((row) => Student.fromRow(row))
        .where((s) => s.name.isNotEmpty)
        .toList();

    // 번호 기준 정렬
    students.sort((a, b) {
      final na = int.tryParse(a.number) ?? 0;
      final nb = int.tryParse(b.number) ?? 0;
      return na.compareTo(nb);
    });

    return students;
  }
}
