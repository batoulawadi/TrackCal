
import '../models/models.dart';

// Method to create a diet plan
DietPlan createPlan(
  String name,
  String breakfast,
  int breakfastCalories,
  String lunch,
  int lunchCalories,
  String dinner,
  int dinnerCalories,
  String snack,
  int snackCalories,
) {
  return DietPlan(name, [
    Meal('Breakfast', breakfast, breakfastCalories),
    Meal('Lunch', lunch, lunchCalories),
    Meal('Dinner', dinner, dinnerCalories),
    Meal('Snacks', snack, snackCalories),
  ]);
}

// List containing all calorie ranges and their meal plans
List<CalorieRange> calorieRanges = [

  CalorieRange(
    1100, 1299,
    createPlan('Plan A', 'Boiled eggs and toast', 250, 'Grilled chicken and salad', 400, 'Grilled fish and vegetables', 400, 'Apple', 150),
    createPlan('Plan B', 'Oatmeal and banana', 260, 'Chicken sandwich', 420, 'Rice and vegetables', 410, 'Yogurt', 160),
  ),

  CalorieRange(
    1300, 1499,
    createPlan('Plan A', 'Eggs and whole wheat toast', 300, 'Chicken and rice', 450, 'Grilled fish and potatoes', 450, 'Fruit and yogurt', 150),
    createPlan('Plan B', 'Oatmeal and milk', 300, 'Tuna sandwich and salad', 470, 'Chicken with vegetables', 460, 'Banana and nuts', 170),
  ),

  CalorieRange(
    1500, 1699,
    createPlan('Plan A', 'Oatmeal and banana', 350, 'Grilled chicken and rice', 500, 'Fish and vegetables', 500, 'Apple and yogurt', 200),
    createPlan('Plan B', 'Eggs and toast', 350, 'Chicken sandwich and salad', 520, 'Rice with grilled chicken', 520, 'Fruit and nuts', 210),
  ),

  CalorieRange(
    1700, 1899,
    createPlan('Plan A', 'Eggs, toast and milk', 400, 'Chicken with rice and salad', 550, 'Grilled fish and potatoes', 600, 'Fruit and yogurt', 200),
    createPlan('Plan B', 'Oatmeal, banana and milk', 400, 'Turkey sandwich and salad', 570, 'Chicken and vegetables with rice', 600, 'Nuts and fruit', 230),
  ),

  CalorieRange(
    1900, 2099,
    createPlan('Plan A', 'Oatmeal and peanut butter', 450, 'Chicken and rice', 600, 'Fish with potatoes and salad', 650, 'Yogurt and fruit', 250),
    createPlan('Plan B', 'Eggs, toast and avocado', 450, 'Tuna sandwich and fruit', 620, 'Grilled chicken and pasta', 680, 'Banana and nuts', 250),
  ),

  CalorieRange(
    2100, 2299,
    createPlan('Plan A', 'Eggs, toast and milk', 500, 'Chicken and rice', 650, 'Fish and potatoes', 700, 'Fruit and nuts', 300),
    createPlan('Plan B', 'Oatmeal and banana', 500, 'Turkey sandwich and salad', 680, 'Chicken pasta', 720, 'Yogurt and fruit', 300),
  ),

  CalorieRange(
    2300, 2499,
    createPlan('Plan A', 'Eggs and avocado toast', 500, 'Chicken, rice and salad', 700, 'Fish and potatoes', 800, 'Yogurt and nuts', 350),
    createPlan('Plan B', 'Oatmeal, milk and banana', 520, 'Turkey sandwich and fruit', 720, 'Chicken pasta and vegetables', 800, 'Fruit and nuts', 360),
  ),

  CalorieRange(
    2500, 2699,
    createPlan('Plan A', 'Eggs, toast and milk', 550, 'Chicken and rice', 750, 'Grilled fish and potatoes', 850, 'Banana and nuts', 400),
    createPlan('Plan B', 'Oatmeal and peanut butter', 550, 'Turkey sandwich and salad', 780, 'Chicken pasta', 870, 'Yogurt and fruit', 400),
  ),

  CalorieRange(
    2700, 2899,
    createPlan('Plan A', 'Eggs, toast and avocado', 600, 'Chicken and rice', 800, 'Fish with potatoes', 900, 'Yogurt and nuts', 450),
    createPlan('Plan B', 'Oatmeal, banana and milk', 600, 'Chicken sandwich and salad', 820, 'Chicken pasta and vegetables', 930, 'Fruit and nuts', 450),
  ),

  CalorieRange(
    2900, 3099,
    createPlan('Plan A', 'Eggs, toast and milk', 650, 'Chicken, rice and salad', 850, 'Fish and potatoes', 1000, 'Fruit and nuts', 450),
    createPlan('Plan B', 'Oatmeal, banana and peanut butter', 650, 'Turkey sandwich and salad', 880, 'Chicken pasta', 1000, 'Yogurt and fruit', 470),
  ),
];

// Find the calorie range that contains the suggested calories
CalorieRange? getCalorieRange(int calories) {
  for (CalorieRange range in calorieRanges) {
    if (calories >= range.minCalories &&
        calories <= range.maxCalories) {
      return range;
    }
  }

  return null;
}
