
import 'package:flutter_test/flutter_test.dart';
import 'package:wisata_sumut/main.dart';

void main() {
  testWidgets('Aplikasi Wisata Sumut berhasil dibuat', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const WisataApp());

    expect(find.text('Wisata Sumut'), findsWidgets);
  });
}
