class Student {
  final String number;
  final String name;
  final String phone;
  final String motherName;
  final String motherPhone;
  final String fatherName;
  final String fatherPhone;
  final String guardianName;
  final String guardianPhone;

  Student({
    required this.number,
    required this.name,
    required this.phone,
    required this.motherName,
    required this.motherPhone,
    required this.fatherName,
    required this.fatherPhone,
    required this.guardianName,
    required this.guardianPhone,
  });

  // 시트 행을 Student로 변환
  // 컬럼 순서: [타임스탬프, 번호, 이름, 휴대폰, 母성함, 母번호, 父성함, 父번호, 보호자성함, 보호자번호]
  factory Student.fromRow(List row) {
    String safe(int i) =>
        (i < row.length && row[i] != null) ? row[i].toString().trim() : '';

    return Student(
      number: safe(1),
      name: safe(2),
      phone: safe(3),
      motherName: safe(4),
      motherPhone: safe(5),
      fatherName: safe(6),
      fatherPhone: safe(7),
      guardianName: safe(8),
      guardianPhone: safe(9),
    );
  }
}
