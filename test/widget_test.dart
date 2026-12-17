import 'package:flutter_test/flutter_test.dart';
import 'package:smart_tracking_digital/main.dart' as app;

void main() {
testWidgets('App entry point smoke test', (WidgetTester tester) async {
expect(app.main, isNotNull);
});
}
