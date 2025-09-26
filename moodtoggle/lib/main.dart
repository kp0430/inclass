import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
void main() {
runApp(
ChangeNotifierProvider(
create: (context) => MoodModel(),
child: MyApp(),
),
);
}
// Mood Model - The "Brain" of our app
class MoodModel with ChangeNotifier {

String _currentMood = '😐';
String get currentMood => _currentMood;

Color _bgcolor = Colors.yellow;
Color get bgcolor => _bgcolor;

 Map<String,int> _moodCounts = {
  'Happy': 0,
  'Sad':0,
  'Excited':0
};

Map<String, int> get moodCounts => _moodCounts;

void setHappy(  ) {
_currentMood = '😊';
_bgcolor = Colors.yellow;
_moodCounts['Happy'] = _moodCounts['Happy']! + 1;
notifyListeners();
}
void setSad() {
_currentMood = '😢';
_bgcolor = Colors.blue;
_moodCounts['Sad'] = _moodCounts['Sad']! + 1;
notifyListeners();
}
void setExcited() {
_currentMood = '🎉 ';
_bgcolor = Colors.orange;
_moodCounts['Excited'] = _moodCounts['Excited']! + 1;
notifyListeners();
}
}
// Main App Widget
class MyApp extends StatelessWidget {
  const MyApp({super.key});

@override
Widget build(BuildContext context) {
return MaterialApp(
title: 'Mood Toggle Challenge',
theme: ThemeData(primarySwatch: Colors.blue),
home: HomePage(),
);
}
}
// Home Page 
class HomePage extends StatelessWidget {
  const HomePage({super.key});

@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(title: Text('Mood Toggle Challenge')),
body: Consumer<MoodModel>(
builder: (context, MoodModel, child) {
  return AnimatedContainer(
color: MoodModel.bgcolor,
duration: Duration(milliseconds: 200),
child: Column(
mainAxisAlignment: MainAxisAlignment.center,
children: [
Text('How are you feeling?', style: TextStyle(fontSize:
24)),
SizedBox(height: 30),
MoodDisplay(),
SizedBox(height: 50),
MoodButtons(),
SizedBox(height: 30),
MoodCounter()

],
),
);
}
),
);
}

}
// Widget that displays the current mood
class MoodDisplay extends StatelessWidget {
  const MoodDisplay({super.key});

@override
Widget build(BuildContext context) {
return Consumer<MoodModel>(
builder: (context, moodModel, child) {
return Text(moodModel.currentMood, style: TextStyle(fontSize:
140));
},
);
}
}
// Widget with buttons to change the mood
class MoodButtons extends StatelessWidget {
  const MoodButtons({super.key});

@override
Widget build(BuildContext context) {
return Row(
mainAxisAlignment: MainAxisAlignment.spaceEvenly,
children: [
ElevatedButton(
onPressed: () {
Provider.of<MoodModel>(context, listen: false).setHappy();
},
child: Text('Happy 😊 '),
),
ElevatedButton(
onPressed: () {
Provider.of<MoodModel>(context, listen: false).setSad();
},
child: Text('Sad 😢 '),
),
ElevatedButton(
onPressed: () {
Provider.of<MoodModel>(context, listen:
false).setExcited();
},
child: Text('Excited 🎉 '),
),
],
);
}
}

class MoodCounter extends StatelessWidget {
  const MoodCounter({super.key});

  @override
Widget build(BuildContext context) {
  return Consumer<MoodModel> (
    builder: (context, MoodModel, child) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Text("Happy: ${MoodModel.moodCounts['Happy']}"),
          Text("Sad: ${MoodModel.moodCounts['Sad']} "),
          Text("Excited: ${MoodModel.moodCounts['Excited']} ")

        ],
      );
    }
    );
}
}