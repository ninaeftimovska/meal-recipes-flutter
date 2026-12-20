
import 'package:flutter_test/flutter_test.dart';
import 'package:meal_recipes/main.dart';

void main() {
  testWidgets('Meal Recipes app starts', (WidgetTester tester) async {
    await tester.pumpWidget(const MealRecipesApp());

    expect(find.text('Meal Recipes'), findsOneWidget);
  });
}
