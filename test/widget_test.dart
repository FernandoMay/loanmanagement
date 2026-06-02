import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:loan_management/main.dart';
import 'package:loan_management/core/di/injection_container.dart' as di;

void main() {
  setUp(() async {
    await GetIt.instance.reset();
    di.initializeDependencies();
  });

  testWidgets('App renders', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}