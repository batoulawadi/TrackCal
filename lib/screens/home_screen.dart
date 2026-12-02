
import 'package:flutter/material.dart';
import '../data/data.dart';
import '../models/models.dart';

const Color sageGreen = Color(0xFF789B78);
const Color darkGreen = Color(0xFF365B3A);
const Color lightSage = Color(0xFFE4ECD9);
const Color backgroundColor = Color(0xFFF7F5ED);
const Color textColor = Color(0xFF292D29);
const Color borderColor = Color(0xFFE5E1D6);

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => HomeScreenState();
}

class HomeScreenState extends State<HomeScreen> {
  final nameController = TextEditingController();
  final ageController = TextEditingController();
  final heightController = TextEditingController();
  final weightController = TextEditingController();

  final breakfastController = TextEditingController();
  final lunchController = TextEditingController();
  final snackOneController = TextEditingController();
  final dinnerController = TextEditingController();
  final snackTwoController = TextEditingController();

  String? gender;
  String? activityLevel;

  double bmi = 0;
  double bmr = 0;
  double tdee = 0;

  int consumedCalories = 0;
  int suggestedCalories = 0;

  bool showResults = false;
  bool showCalories = false;
  bool showGoalResult = false;

  String dailyResult = '';
  String selectedGoal = 'No Goal';

  CalorieRange? selectedRange;

  void calculateHealthMetrics() {
    double height = double.parse(heightController.text);
    double weight = double.parse(weightController.text);
    int age = int.parse(ageController.text);

    if (height <= 0 || weight <= 0 || age <= 0) return;
    if (gender == null || activityLevel == null) return;

    double heightInMeters = height / 100;
    bmi = weight / (heightInMeters * heightInMeters);

    if (gender == 'Male') {
      bmr = 10 * weight + 6.25 * height - 5 * age + 5;
    } else {
      bmr = 10 * weight + 6.25 * height - 5 * age - 161;
    }

    double activityFactor = 1.2;

    if (activityLevel == 'Light') {
      activityFactor = 1.375;
    } else if (activityLevel == 'Moderate') {
      activityFactor = 1.55;
    } else if (activityLevel == 'Very Active') {
      activityFactor = 1.725;
    }

    tdee = bmr * activityFactor;
  
    setState(() {
      showResults = true;
      showCalories = false;
      showGoalResult = false;
      dailyResult = '';
    });
  }

  void calculateConsumedCalories() {
    int breakfast = int.tryParse(breakfastController.text) ?? 0;
    int lunch = int.tryParse(lunchController.text) ?? 0;
    int snackOne = int.tryParse(snackOneController.text) ?? 0;
    int dinner = int.tryParse(dinnerController.text) ?? 0;
    int snackTwo = int.tryParse(snackTwoController.text) ?? 0;

    consumedCalories =
        breakfast + lunch + snackOne + dinner + snackTwo;

    setState(() {
      showCalories = true;
      dailyResult = '';
      showGoalResult = false;
    });
  }

  void analyzeCalories() {
    double difference = consumedCalories - tdee;
    double tolerance = tdee * 0.05;

    setState(() {
      if (difference.abs() <= tolerance) {
        dailyResult = 'Maintenance';
      } else if (difference < 0) {
        dailyResult = 'Calorie Deficit';
      } else {
        dailyResult = 'Calorie Surplus';
      }
    });
  }

  void calculateGoalCalories() {
    setState(() {
      if (selectedGoal == 'Lose Weight') {
        suggestedCalories = (tdee - 300).round();
      } else if (selectedGoal == 'Gain Weight') {
        suggestedCalories = (tdee + 300).round();
      } else {
        suggestedCalories = tdee.round();
      }

      selectedRange = getCalorieRange(suggestedCalories);
      showGoalResult = true;
    });
  }

  Widget sectionTitle(String title, String subtitle) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14, top: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.bold,
              color: darkGreen,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: const TextStyle(
              color: Colors.black54,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget calorieField(
    String label,
    TextEditingController controller,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          labelText: label,
          hintText: 'Enter $label calories',
          prefixIcon: const Icon(
            Icons.restaurant_outlined,
            color: sageGreen,
          ),
        ),
      ),
    );
  }

  Widget resultCard(
    String title,
    String value,
    IconData icon,
  ) {
    return Expanded(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            children: [
              Icon(icon, color: sageGreen, size: 26),
              const SizedBox(height: 8),
              Text(
                title,
                style: const TextStyle(
                  color: Colors.black54,
                  fontSize: 13,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                value,
                style: const TextStyle(
                  color: darkGreen,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildDietPlan(DietPlan plan) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.restaurant_menu, color: sageGreen),
                const SizedBox(width: 8),
                Text(
                  plan.name,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: darkGreen,
                  ),
                ),
              ],
            ),
            const Divider(height: 24),

            for (Meal meal in plan.meals) ...[
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.circle,
                    size: 9,
                    color: sageGreen,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          meal.name,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: darkGreen,
                          ),
                        ),
                        Text(meal.food),
                      ],
                    ),
                  ),
                  Text(
                    '${meal.calories} kcal',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: sageGreen,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
            ],

            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: lightSage,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Total Calories',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: darkGreen,
                    ),
                  ),
                  Text(
                    '${plan.getTotalCalories()} kcal',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: darkGreen,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildStatusCard() {
    Color statusColor = sageGreen;
    IconData statusIcon = Icons.check_circle_outline;

    if (dailyResult == 'Calorie Deficit') {
      statusColor = darkGreen;
      statusIcon = Icons.trending_down;
    } else if (dailyResult == 'Calorie Surplus') {
      statusColor = Colors.orange.shade700;
      statusIcon = Icons.trending_up;
    }

    return Card(
      color: lightSage,
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            Icon(statusIcon, color: statusColor, size: 34),
            const SizedBox(height: 8),
            const Text(
              'Your Daily Calorie Status',
              style: TextStyle(
                color: darkGreen,
                fontWeight: FontWeight.bold,
                fontSize: 17,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              dailyResult,
              style: TextStyle(
                color: statusColor,
                fontWeight: FontWeight.bold,
                fontSize: 21,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'This result compares your consumed calories with your estimated daily energy needs.',
              textAlign: TextAlign.center,
              style: TextStyle(color: textColor),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildCalorieComparison() {
    double maxCalories =
        consumedCalories > tdee ? consumedCalories.toDouble() : tdee;

    double consumedProgress =
        maxCalories == 0 ? 0 : consumedCalories / maxCalories;

    double tdeeProgress =
        maxCalories == 0 ? 0 : tdee / maxCalories;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Calorie Comparison',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: darkGreen,
              ),
            ),
            const SizedBox(height: 18),
            Text('Consumed: $consumedCalories kcal'),
            const SizedBox(height: 6),
            LinearProgressIndicator(
              value: consumedProgress,
              minHeight: 12,
              backgroundColor: lightSage,
              color: sageGreen,
              borderRadius: BorderRadius.circular(10),
            ),
            const SizedBox(height: 18),
            Text('TDEE: ${tdee.round()} kcal'),
            const SizedBox(height: 6),
            LinearProgressIndicator(
              value: tdeeProgress,
              minHeight: 12,
              backgroundColor: lightSage,
              color: darkGreen,
              borderRadius: BorderRadius.circular(10),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    ageController.dispose();
    heightController.dispose();
    weightController.dispose();
    breakfastController.dispose();
    lunchController.dispose();
    snackOneController.dispose();
    dinnerController.dispose();
    snackTwoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('TrackCal'),
        leading: const Padding(
          padding: EdgeInsets.only(left: 12),
          child: Icon(
            Icons.eco_outlined,
            color: sageGreen,
            size: 28,
          ),
        ),
      ),

      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: lightSage,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Welcome to TrackCal!',
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                    color: darkGreen,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Your simple companion for tracking daily calories and wellness.',
                  style: TextStyle(
                    fontSize: 15,
                    color: textColor,
                  ),
                ),
              ],
            ),
          ),

          sectionTitle(
            'Personal Information',
            'Enter your details to calculate your daily needs.',
          ),

          TextField(
            controller: nameController,
            decoration: const InputDecoration(
              labelText: 'Name',
              hintText: 'Enter your name',
              prefixIcon: Icon(Icons.person_outline, color: sageGreen),
            ),
          ),

          const SizedBox(height: 14),

          TextField(
            controller: ageController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Age',
              hintText: 'Enter your age',
              prefixIcon: Icon(Icons.calendar_today_outlined, color: sageGreen),
            ),
          ),

          const SizedBox(height: 14),

          DropdownButtonFormField<String>(
            value: gender,
            hint: const Text('Select your gender'),
            decoration: const InputDecoration(
              labelText: 'Gender',
              prefixIcon: Icon(Icons.person_outline, color: sageGreen),
            ),
            items: const [
              DropdownMenuItem(value: 'Female', child: Text('Female')),
              DropdownMenuItem(value: 'Male', child: Text('Male')),
            ],
            onChanged: (value) {
              setState(() {
                gender = value;
              });
            },
          ),

          const SizedBox(height: 14),

          TextField(
            controller: heightController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Height (cm)',
              hintText: 'Enter your height in cm',
              prefixIcon: Icon(Icons.height, color: sageGreen),
            ),
          ),

          const SizedBox(height: 14),

          TextField(
            controller: weightController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Weight (kg)',
              hintText: 'Enter your weight in kg',
              prefixIcon: Icon(Icons.monitor_weight_outlined, color: sageGreen),
            ),
          ),

          const SizedBox(height: 14),

          DropdownButtonFormField<String>(
            value: activityLevel,
            hint: const Text('Select your activity level'),
            decoration: const InputDecoration(
              labelText: 'Activity Level',
              prefixIcon: Icon(Icons.directions_run, color: sageGreen),
            ),
            items: const [
              DropdownMenuItem(value: 'Low', child: Text('Low')),
              DropdownMenuItem(value: 'Light', child: Text('Light')),
              DropdownMenuItem(value: 'Moderate', child: Text('Moderate')),
              DropdownMenuItem(value: 'Very Active', child: Text('Very Active')),
            ],
            onChanged: (value) {
              setState(() {
                activityLevel = value;
              });
            },
          ),

          const SizedBox(height: 20),

          ElevatedButton.icon(
            onPressed: () {
              if (nameController.text.trim().isNotEmpty &&
                  ageController.text.isNotEmpty &&
                  heightController.text.isNotEmpty &&
                  weightController.text.isNotEmpty &&
                  gender != null &&
                  activityLevel != null) {
                calculateHealthMetrics();
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Please complete all your information.'),
                  ),
                );
              }
            },
            icon: const Icon(Icons.calculate_outlined),
            label: const Text('Calculate My Results'),
          ),

          if (showResults) ...[
            sectionTitle(
              'Your Health Results',
              'Here are your estimated daily health metrics.',
            ),

            Card(
              color: lightSage,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Text(
                      'Hello, ${nameController.text}!',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: darkGreen,
                      ),
                    ),
                    const SizedBox(height: 15),
                    Row(
                      children: [
                        resultCard(
                          'BMI',
                          bmi.toStringAsFixed(1),
                          Icons.monitor_weight_outlined,
                        ),
                        resultCard(
                          'BMR',
                          bmr.round().toString(),
                          Icons.local_fire_department_outlined,
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        resultCard(
                          'TDEE',
                          tdee.round().toString(),
                          Icons.bolt_outlined,
                        ),
                      ],
                    ),
                    const SizedBox(height: 5),
                    const Text(
                      'Calories are shown in kcal.',
                      style: TextStyle(color: Colors.black54),
                    ),
                  ],
                ),
              ),
            ),

            sectionTitle(
              'Daily Calories Consumed',
              'Enter the calories you consumed in each meal.',
            ),

            calorieField('Breakfast', breakfastController),
            calorieField('Lunch', lunchController),
            calorieField('Snack 1', snackOneController),
            calorieField('Dinner', dinnerController),
            calorieField('Snack 2', snackTwoController),

            ElevatedButton.icon(
              onPressed: calculateConsumedCalories,
              icon: const Icon(Icons.calculate_outlined),
              label: const Text('Calculate Total Calories'),
            ),

            if (showCalories) ...[
              sectionTitle(
                'Calorie Summary',
                'Compare your food intake with your daily energy needs.',
              ),

              Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    children: [
                      const Text(
                        'Consumed Calories',
                        style: TextStyle(
                          color: darkGreen,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '$consumedCalories kcal',
                        style: const TextStyle(
                          color: sageGreen,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text('Your TDEE: ${tdee.round()} kcal'),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: 110,
                        height: 110,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            CircularProgressIndicator(
                              value: (consumedCalories / (tdee <= 0 ? 1 : tdee))
                                  .clamp(0.0, 1.0),
                              strokeWidth: 10,
                              backgroundColor: lightSage,
                              color: sageGreen,
                            ),
                            Text(
                              '${((consumedCalories / (tdee <= 0 ? 1 : tdee)) * 100).round()}%',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 20,
                                color: darkGreen,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Percentage of your TDEE consumed',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.black54),
                      ),
                    ],
                  ),
                ),
              ),

              buildCalorieComparison(),

              const SizedBox(height: 12),

              ElevatedButton.icon(
                onPressed: analyzeCalories,
                icon: const Icon(Icons.analytics_outlined),
                label: const Text('Analyze My Calories'),
              ),

              if (dailyResult.isNotEmpty) ...[
                const SizedBox(height: 12),
                buildStatusCard(),
              ],

              sectionTitle(
                'Your Goal',
                'Choose what you would like to work towards.',
              ),

              Column(
                children: [
                  _goalOption('Lose Weight', Icons.trending_down),
                  _goalOption('Gain Weight', Icons.trending_up),
                  _goalOption('Maintain Weight', Icons.balance),
                  _goalOption('No Goal', Icons.flag_outlined),
                ],
              ),

              ElevatedButton.icon(
                onPressed: selectedGoal == 'No Goal'
                    ? null
                    : calculateGoalCalories,
                icon: const Icon(Icons.restaurant_menu),
                label: const Text('Calculate Suggested Calories'),
              ),

              if (showGoalResult) ...[
                const SizedBox(height: 18),

                Card(
                  color: lightSage,
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        const Icon(
                          Icons.local_fire_department,
                          color: darkGreen,
                          size: 32,
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Suggested Daily Calories',
                          style: TextStyle(
                            color: darkGreen,
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '$suggestedCalories kcal',
                          style: const TextStyle(
                            color: darkGreen,
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                sectionTitle(
                  'Your Diet Plan Options',
                  'Choose between these two predefined meal plans.',
                ),

                if (selectedRange != null) ...[
                  buildDietPlan(selectedRange!.planA),
                  const SizedBox(height: 12),
                  buildDietPlan(selectedRange!.planB),
                ],

                if (selectedRange == null)
                  const Card(
                    child: Padding(
                      padding: EdgeInsets.all(16),
                      child: Text(
                        'No meal plans available for these calories.',
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
              ],
            ],
          ],

          const SizedBox(height: 25),

          const Center(
            child: Text(
              'TrackCal • Your daily wellness companion',
              style: TextStyle(
                color: Colors.black54,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _goalOption(String goal, IconData icon) {
    bool isSelected = selectedGoal == goal;

    return Card(
      color: isSelected ? lightSage : Colors.white,
      child: ListTile(
        leading: Icon(icon, color: darkGreen),
        title: Text(
          goal,
          style: const TextStyle(
            color: textColor,
            fontWeight: FontWeight.w600,
          ),
        ),
        trailing: Icon(
          isSelected ? Icons.radio_button_checked : Icons.radio_button_off,
          color: sageGreen,
        ),
        onTap: () {
          setState(() {
            selectedGoal = goal;
            showGoalResult = false;
            selectedRange = null;
          });
        },
      ),
    );
  }
}
