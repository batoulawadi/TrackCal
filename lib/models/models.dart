class UserProfile {
  String name;
  int age;
  String gender;
  double height;
  double weight;
  String activityLevel;

  UserProfile({
    required this.name,
    required this.age,
    required this.gender,
    required this.height,
    required this.weight,
    required this.activityLevel,
  });
}

class MealEntry {
  String mealName;
  int calories;

  MealEntry({
    required this.mealName,
    required this.calories,
  });
}

class UserGoal {
  String goal;

  UserGoal({
    required this.goal,
  });
}
class Meal {
  String name;
  String food;
  int calories;

  Meal(this.name, this.food, this.calories);
}

class DietPlan {
  String name;
  List<Meal> meals;

  DietPlan(this.name, this.meals);

  int getTotalCalories() {
    int total = 0;

    for (Meal meal in meals) {
      total = total + meal.calories;
    }

    return total;
  }
}

class CalorieRange {
  int minCalories;
  int maxCalories;
  DietPlan planA;
  DietPlan planB;

  CalorieRange(
    this.minCalories,
    this.maxCalories,
    this.planA,
    this.planB,
  );
}
