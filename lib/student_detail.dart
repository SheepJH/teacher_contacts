import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'student.dart';

class StudentDetailPage extends StatelessWidget {
  final Student student;
  const StudentDetailPage({super.key, required this.student});

  Future<void> _launch(
    BuildContext context, {
    required String scheme,
    required String phone,
    required String emptyMsg,
    required String failMsg,
    required String errorPrefix,
  }) async {
    final cleaned = phone.replaceAll(RegExp(r'[^0-9+]'), '');
    if (cleaned.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(emptyMsg)),
      );
      return;
    }
    final uri = Uri.parse('$scheme:$cleaned');
    try {
      final ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
      if (!ok && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('$failMsg: $cleaned')),
        );
      }
    } catch (e) {
      if (context.mounted) {
        final msg = e.toString().replaceFirst('Exception: ', '');
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('$errorPrefix: $msg')),
        );
      }
    }
  }

  Future<void> _call(BuildContext context, String phone) => _launch(
        context,
        scheme: 'tel',
        phone: phone,
        emptyMsg: '전화번호가 없습니다',
        failMsg: '전화 앱을 열 수 없습니다',
        errorPrefix: '전화 연결 중 오류가 발생했습니다',
      );

  Future<void> _sms(BuildContext context, String phone) => _launch(
        context,
        scheme: 'sms',
        phone: phone,
        emptyMsg: '전화번호가 없습니다',
        failMsg: '문자 앱을 열 수 없습니다',
        errorPrefix: '문자 연결 중 오류가 발생했습니다',
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('${student.number}번 ${student.name}')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _section('학생'),
          _phoneTile(context, '본인', student.phone),
          const Divider(height: 32),
          _section('어머니'),
          if (student.motherName.isNotEmpty)
            ListTile(
              leading: const Icon(Icons.person),
              title: Text(student.motherName),
            ),
          _phoneTile(context, '어머니 번호', student.motherPhone),
          const Divider(height: 32),
          _section('아버지'),
          if (student.fatherName.isNotEmpty)
            ListTile(
              leading: const Icon(Icons.person),
              title: Text(student.fatherName),
            ),
          _phoneTile(context, '아버지 번호', student.fatherPhone),
          const Divider(height: 32),
          _section('보호자'),
          if (student.guardianName.isNotEmpty)
            ListTile(
              leading: const Icon(Icons.person),
              title: Text(student.guardianName),
            ),
          _phoneTile(context, '보호자 번호', student.guardianPhone),
        ],
      ),
    );
  }

  Widget _section(String title) => Padding(
        padding: const EdgeInsets.only(top: 8, bottom: 4),
        child: Text(
          title,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: Colors.grey,
          ),
        ),
      );

  Widget _phoneTile(BuildContext context, String label, String phone) {
    if (phone.isEmpty) return const SizedBox.shrink();
    return ListTile(
      leading: const Icon(Icons.phone, color: Colors.green),
      title: Text(label),
      subtitle: Text(phone),
      trailing: IconButton(
        icon: const Icon(Icons.message, color: Colors.blue),
        tooltip: '문자',
        onPressed: () => _sms(context, phone),
      ),
      onTap: () => _call(context, phone),
    );
  }
}
