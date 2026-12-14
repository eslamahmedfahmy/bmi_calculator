import 'package:material_ui/material_ui.dart';

class BmiResult extends StatelessWidget {
  final bool isMale;
  final int age;
  final int result;
  final String category;

  BmiResult({
    super.key,
    required this.isMale,
    required this.result,
    required this.age,
  }) : category = _categoryFor(isMale: isMale, age: age, result: result);

  static String _categoryFor({
    required bool isMale,
    required int age,
    required int result,
  }) {
    if (isMale && age >= 20 || !isMale && age >= 18) {
      if (result < 16) {
        return 'Severe Thinness \n نحافة شديده';
      }
      else if (result >= 16 && result < 17) {
        return 'Moderate Thinness \n نحافة معدتلة';
      }
      else if (result >= 17 && result < 19) {
        return 'mild Thinness  \n نحافة خفيفه ';
      }
      else if (result >= 19 && result < 25) {
        return 'Normal \n طبيعي';
      }
      else if (result >= 25 && result < 30) {
        return 'Overweight \n زيادة الوزن';
      } else if (result >= 30 && result < 35) {
        return 'Obese class I \n فئة السمنة الاولي';
      } else if (result >= 35 && result < 40) {
        return 'Obese class II \n فئة السمنة الثانيه';
      } else if (result >= 40) {
        return 'Obese class III \n فئة السمنة الثالثه';
      }
    }
    else {
      return '';
    }
    return '';
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: (){
            Navigator.pop(context);
          },
          icon: const Icon(
            Icons.arrow_back_ios,
          ),
        ),
        title: const Center(
          child: Text(
            'BMI Result',
          ),
        ),
        backgroundColor: Colors.black,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Gender : ${isMale ? 'Male' : 'Female'}',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 30.0,
              ),
            ),
            Text('Result : $result ',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 30.0,
              ),
            ),
            Text('Age : $age',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 30.0,
              ),
            ),

            Text(category,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 30.0,
              ),
            ),

          ],
        ),
      ),
    );
  }
}