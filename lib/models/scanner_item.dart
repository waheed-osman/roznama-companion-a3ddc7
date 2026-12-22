import 'dart:convert';

class ScannerItem {
  final String id;
  final String codeText;
  final String scanType;
  final DateTime scannedAt;

  ScannerItem({
    required this.id,
    required this.codeText,
    required this.scanType,
    required this.scannedAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'codeText': codeText,
      'scanType': scanType,
      'scannedAt': scannedAt.toIso8601String(),
    };
  }

  factory ScannerItem.fromMap(Map<String, dynamic> map) {
    return ScannerItem(
      id: map['id'] ?? '',
      codeText: map['codeText'] ?? '',
      scanType: map['scanType'] ?? 'QR/Barcode',
      scannedAt: DateTime.parse(map['scannedAt'] ?? DateTime.now().toIso8601String()),
    );
  }

  String toJson() => json.encode(toMap());
  factory ScannerItem.fromJson(String source) => ScannerItem.fromMap(json.decode(source));
}
