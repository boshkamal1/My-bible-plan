import 'package:bible_journey/state/app_state.dart';
import 'package:bible_journey/ui/setup_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets(
      'creating an iPhone plan offers a reminder and cancelling preserves the plan',
      (tester) async {
    SharedPreferences.setMockInitialValues({});
    final state = AppState(await SharedPreferences.getInstance())..load();
    await tester.pumpWidget(ChangeNotifierProvider.value(
        value: state,
        child: MaterialApp(
            home: Builder(
                builder: (context) => Scaffold(
                    body: TextButton(
                        onPressed: () => Navigator.of(context).push(
                            MaterialPageRoute(
                                builder: (_) => const SetupScreen())),
                        child: const Text('Setup')))))));
    await tester.tap(find.text('Setup'));
    await tester.pumpAndSettle();
    final start = find.text('ابدأ الرحلة');
    await tester.scrollUntilVisible(start, 450,
        scrollable: find.byType(Scrollable).first);
    await tester.tap(start);
    await tester.pumpAndSettle();
    expect(state.hasPlan, isTrue);
    await tester.tap(find.text('فكّرني بميعاد القراية'));
    await tester.pumpAndSettle();
    expect(find.byType(TimePickerDialog), findsOneWidget);
    await tester.tap(find.text('Cancel').first);
    await tester.pumpAndSettle();
    expect(find.text('Setup'), findsOneWidget);
    expect(state.hasPlan, isTrue);
    state.dispose();
  }, variant: TargetPlatformVariant.only(TargetPlatform.iOS));
}
