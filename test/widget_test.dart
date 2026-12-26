import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:profile_settings_form/main.dart';

void main() {
  testWidgets('Validates fields, saves profile, and reloads on restart', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues({});

    await tester.pumpWidget(const ProfileSettingsApp());
    await tester.pumpAndSettle();

    expect(find.byType(Form), findsOneWidget);
    expect(
      find.text(
        'No profile saved yet. Fill out the form and tap Save Profile.',
      ),
      findsOneWidget,
    );

    // Submitting empty form triggers Name and Email validation errors.
    await tester.ensureVisible(find.text('Save Profile'));
    await tester.tap(find.text('Save Profile'));
    await tester.pump();

    expect(find.text('Name cannot be empty.'), findsOneWidget);
    expect(find.text('Please enter a valid email containing @.'), findsOneWidget);

    // Enter invalid email without @.
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Name'),
      'Warda Mehmood',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Email'),
      'invalid-email',
    );
    await tester.tap(find.text('Save Profile'));
    await tester.pump();

    expect(find.text('Name cannot be empty.'), findsNothing);
    expect(find.text('Please enter a valid email containing @.'), findsOneWidget);

    // Enter valid email and short bio, then save.
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Email'),
      'warda@example.com',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Short Bio'),
      'Software Engineering student learning Flutter.',
    );
    await tester.tap(find.text('Save Profile'));
    await tester.pumpAndSettle();

    expect(find.text('Profile saved locally!'), findsOneWidget);
    expect(find.text('Saved Profile'), findsOneWidget);

    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('profile_name'), 'Warda Mehmood');
    expect(prefs.getString('profile_email'), 'warda@example.com');
    expect(
      prefs.getString('profile_bio'),
      'Software Engineering student learning Flutter.',
    );

    // Simulate restarting the app by mounting a fresh ProfileSettingsApp.
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpWidget(const ProfileSettingsApp());
    await tester.pumpAndSettle();

    // Saved values appear both in the form fields and in the Saved Profile card.
    expect(find.text('Warda Mehmood'), findsNWidgets(2));
    expect(find.text('warda@example.com'), findsNWidgets(2));
    expect(
      find.text('Software Engineering student learning Flutter.'),
      findsNWidgets(2),
    );
  });
}
