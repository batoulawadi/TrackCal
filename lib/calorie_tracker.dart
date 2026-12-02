
import 'package:flutter/material.dart';
import 'models/models.dart';
import 'data/data.dart';

class CalorieTracker extends StatefulWidget {
  final int tdee;

  const CalorieTracker({
    super.key,
    required this.tdee,
  });

  @override
  State<CalorieTracker> createState() {
    return CalorieTrackerState();
  }
}

class CalorieTrackerState extends State<CalorieTracker> {

  int consumedCalories = 1250;

  String selectedGoal = 'Lose Weight';

  int? getSuggestedCalories() {
    if (selectedGoal == 'Lose Weight') {
      return widget.tdee - 300;
    } else if (selectedGoal == 'Gain Weight') {
      return widget.tdee + 300;
    } else if (selectedGoal == 'Maintain Weight') {
      return widget.tdee;
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {

    int? suggestedCalories = getSuggestedCalories();

    int difference = widget.tdee - consumedCalories;

    double progress = consumedCalories / widget.tdee;

    if (progress > 1) {
      progress = 1;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        const Text(
          'Calorie Summary',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 15),

        Text('Consumed Calories: $consumedCalories kcal'),

        Text('Your TDEE: ${widget.tdee} kcal'),

        Text(
          difference >= 0
              ? 'Remaining: $difference kcal'
              : 'Above TDEE: ${difference.abs()} kcal',
        ),

        const SizedBox(height: 15),

        LinearProgressIndicator(
          value: progress,
          minHeight: 12,
        ),

        const SizedBox(height: 25),

        const Text(
          'Choose Your Goal',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),

        DropdownButton<String>(
          value: selectedGoal,
          isExpanded: true,
          items: const [
            DropdownMenuItem(
              value: 'Lose Weight',
              child: Text('Lose Weight'),
            ),
            DropdownMenuItem(
              value: 'Gain Weight',
              child: Text('Gain Weight'),
            ),
            DropdownMenuItem(
              value: 'Maintain Weight',
              child: Text('Maintain Weight'),
            ),
            DropdownMenuItem(
              value: 'No Specific Goal',
              child: Text('No Specific Goal'),
            ),
          ],
          onChanged: (newGoal) {
            setState(() {
              selectedGoal = newGoal!;
            });
          },
        ),

        if (suggestedCalories != null) ...[
          const SizedBox(height: 15),

          const Text(
            'Suggested Daily Calories',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          Text('$suggestedCalories kcal per day'),
        ],
      ],
    );
  }
}
