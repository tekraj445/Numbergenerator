import 'package:material_ui/material_ui.dart';
import 'package:numbergenerator/models/check_model.dart';
import 'package:numbergenerator/widgets/numberbutton_widget.dart';


class NumberGeneratorPage extends StatefulWidget {
  const new({super.key});

  @override
  State<NumberGeneratorPage> createState() => _MainPageState();
}

class _MainPageState extends State<NumberGeneratorPage> {

  bool showGame = true;
  final CheckModel model = CheckModel();


  void onNumberSelected(int selected) {
    setState(() {
      model.checkAnswer(selected);
      if (model.isGameOver) {
        showGame = false;
      } else {
        model.newNumbers();
      }
    });
  }

  void onReset() {
    setState(() {
      model.reset();
      showGame = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title:Text("Number Generator"),backgroundColor:Colors.white, centerTitle: true),
      body:  showGame
            ? Container(
                color: Colors.white,
                width: double.infinity,
                height: double.infinity,
                padding: const EdgeInsets.all(20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    NumberbuttonWidget(
                        text: '${model.firstNumber}',
                        onPressed: () => onNumberSelected(model.firstNumber),
                      ),
                    
                     NumberbuttonWidget(
                        text: '${model.secondNumber}',
                        onPressed: () => onNumberSelected(model.secondNumber),
                      ),
                    
                  ],
                ),
              )
            : Container(
                color: model.isWin ? Colors.lightGreen : Colors.blueGrey,
                width: double.infinity,
                height: double.infinity,
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      model.isWin ? 'You Win!' : 'You Lose!',
                      style: const TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'Correct: ${model.correct}',
                      style: const TextStyle(fontSize: 20, color: Colors.white),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Incorrect: ${model.incorrect}',
                      style: const TextStyle(fontSize: 20, color: Colors.white),
                    ),
                    const SizedBox(height: 30),
                    NumberbuttonWidget(
                      text: 'Reset',
                      onPressed: onReset,
                    ),
                  ],
                ),
              ),
      );
  }
}