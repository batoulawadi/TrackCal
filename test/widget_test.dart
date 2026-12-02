import 'package:flutter_test/flutter_test.dart';
import 'package:trackcal/main.dart';

void main() {
  testWidgets('TrackCal app test', (WidgetTester tester) async {
    await tester.pumpWidget(const TrackCalApp());

    expect(find.text('TrackCal'), findsWidgets);
  });
}