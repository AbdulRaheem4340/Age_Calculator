import 'package:flutter/material.dart';

class AgeCalculator extends StatefulWidget {
  const AgeCalculator({super.key});

  @override
  State<AgeCalculator> createState() => _AgeCalculator();
}

class _AgeCalculator extends State<AgeCalculator> {
  final TextEditingController dayController = TextEditingController();
  final TextEditingController monthController = TextEditingController();
  final TextEditingController yearController = TextEditingController();

  String? result;

  void calculateAge() {
    try {
      final int day = int.parse(dayController.text);
      final int month = int.parse(monthController.text);
      final int year = int.parse(yearController.text);

      if (day < 1 ||
          day > 31 ||
          month < 1 ||
          month > 12 ||
          year < 1900 ||
          year > DateTime.now().year) {
        setState(() {
          result = "Please enter a valid date";
        });
        return;
      }

      final birthdate = DateTime(year, month, day);
      final today = DateTime.now();

      // Calculate total days difference
      final totalDays = today.difference(birthdate).inDays;

      // Calculate years
      int ageYear = today.year - birthdate.year;
      if (today.month < birthdate.month ||
          today.month == birthdate.month && today.day < birthdate.day) {
        --ageYear;
      }

      // Calculate remaining days after full years
      DateTime lastBirthday = DateTime(
        birthdate.year + ageYear,
        birthdate.month,
        birthdate.day,
      );
      int remainingDays = today.difference(lastBirthday).inDays;

      setState(() {
        result =
            "You are $ageYear years and $remainingDays days old\n(Total: $totalDays days)";
      });
    } catch (e) {
      setState(() {
        result = "Please enter valid numbers";
      });
    }
  }

  @override
  void dispose() {
    dayController.dispose();
    monthController.dispose();
    yearController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Age Calculator'),
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              SizedBox(height: screenHeight * 0.05),
              const Text(
                'Enter Your Birth Date',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),
              SizedBox(height: screenHeight * 0.05),
              TextField(
                controller: dayController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Day',
                  hintText: 'Enter the day (1-31)',
                  prefixIcon: const Icon(Icons.calendar_today),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  filled: true,
                  fillColor: Colors.blue.shade50,
                ),
              ),
              SizedBox(height: screenHeight * 0.03),
              TextField(
                controller: monthController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Month',
                  hintText: 'Enter the month (1-12)',
                  prefixIcon: const Icon(Icons.calendar_month),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  filled: true,
                  fillColor: Colors.blue.shade50,
                ),
              ),
              SizedBox(height: screenHeight * 0.03),
              TextField(
                controller: yearController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Year',
                  hintText: 'Enter the year',
                  prefixIcon: const Icon(Icons.calendar_view_month),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  filled: true,
                  fillColor: Colors.blue.shade50,
                ),
              ),
              SizedBox(height: screenHeight * 0.05),
              ElevatedButton(
                onPressed: () => calculateAge(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 15,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text(
                  'Calculate Age',
                  style: TextStyle(fontSize: 18),
                ),
              ),
              SizedBox(height: screenHeight * 0.05),
              if (result != null)
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.blue.shade50,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.blue.shade200),
                  ),
                  child: Text(
                    result!,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
