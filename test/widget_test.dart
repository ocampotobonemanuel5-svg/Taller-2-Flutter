import 'package:flutter_test/flutter_test.dart';
import 'package:flutter2/main.dart';

void main() {
  testWidgets('Splash Screen smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that Splash Screen displays 'FLUTTER'
    expect(find.text('FLUTTER'), findsOneWidget);
  });
}
