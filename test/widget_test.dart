// Basic smoke test: verifies the app boots into the WebView screen
// without throwing during the first frame.

import 'package:flutter_test/flutter_test.dart';

import 'package:dash_app/main.dart';
import 'package:dash_app/screens/webview_screen.dart';

void main() {
  testWidgets('App launches directly into WebViewScreen', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const DashApp());

    expect(find.byType(WebViewScreen), findsOneWidget);
  });
}
