import 'package:flutter/material.dart';
void main() {
  runApp(RunMyApp());
}
class RunMyApp extends StatefulWidget {
  const RunMyApp({super.key});

  // This widget is the root of your application.
  @override
  State<RunMyApp> createState() => _RunMyAppState();
}
class _RunMyAppState extends State<RunMyApp> {
  ThemeMode _themeMode = ThemeMode.system;
// use this  method to change the theme
  void changeTheme(ThemeMode themeMode) {
    setState(() {
      _themeMode = themeMode;
    });
  }
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(primarySwatch: Colors.blueGrey
        ,brightness: Brightness.light

      ),
// standard dark theme
      darkTheme: ThemeData(
        brightness: Brightness.dark,
      ),
      themeMode: _themeMode,
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text('Theme Demo '),
        ),
        body: Builder(
          builder: (context) {
            bool isDark = Theme.of(context).brightness == Brightness.dark;

            return AnimatedContainer(
              duration: const Duration(milliseconds: 500),
              // If isDark == True, dark mode, else light mode.
              color: isDark ? Colors.black : Colors.white,
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text('Choose the Theme:'),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        ElevatedButton(
                          onPressed: () {
                            changeTheme(ThemeMode.dark);
                          },
                          child: const Text("Dark Mode"),
                        ),
                        ElevatedButton(
                          onPressed: () {
                            changeTheme(ThemeMode.light);
                          },
                          child: const Text("Light Mode"),
                        ),
                      ],
                    ),


                    Padding(
                      padding:  EdgeInsets.only(top: 10),
                      child: AnimatedContainer(
                        width: 350,
                        height: 200,
                        duration:  Duration(milliseconds: 500),
                        decoration: BoxDecoration(
                          color: isDark ? Colors.white : Colors.grey,
                          // as oval as i could get it
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child:  Center(
                          child: Text(
                            "Mobile App Development",
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
