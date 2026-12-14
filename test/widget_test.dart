import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:bmi_calculator/main.dart';

void main() {
  testWidgets('the app opens on the BMI form with its controls', (tester) async {
    // The form is laid out for a phone; the default 800x600 test surface is
    // too short for it and overflows.
    tester.view.physicalSize = const Size(1080, 2340);
    tester.view.devicePixelRatio = 3.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const MyApp());

    expect(find.text('BMI CALCULATOR'), findsOneWidget);
    expect(find.text('HEIGHT'), findsOneWidget);
    expect(find.text('WEIGHT'), findsOneWidget);
    expect(find.text('AGE'), findsOneWidget);
    expect(find.text('Calculator'), findsOneWidget);
  });
}
