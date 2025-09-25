import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: DefaultTabController(
        length: 4,
        child: _TabsNonScrollableDemo(),
      ),
    );
  }
}
class _TabsNonScrollableDemo extends StatefulWidget {
  @override
  __TabsNonScrollableDemoState createState() =>
      __TabsNonScrollableDemoState();
}
class __TabsNonScrollableDemoState extends State<_TabsNonScrollableDemo>
    with SingleTickerProviderStateMixin, RestorationMixin {
  late TabController _tabController;
  final RestorableInt tabIndex = RestorableInt(0);
  @override
  String get restorationId => 'tab_non_scrollable_demo';
  @override
  void restoreState(RestorationBucket? oldBucket, bool initialRestore) {
    registerForRestoration(tabIndex, 'tab_index');
    _tabController.index = tabIndex.value;
  }
  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      initialIndex: 0,
      length: 4,
      vsync: this,
    );
    _tabController.addListener(() {
      setState(() {
        tabIndex.value = _tabController.index;
      });
    });
  }
  @override
  void dispose() {
    _tabController.dispose();
    tabIndex.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
// For the ToDo task hint: consider defining the widget and name of the tabs here
    final tabs = ['Tab 1', 'Tab 2', 'Tab 3', 'Tab 4'];
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(
          'Tabs Demo',
        ),
        bottom: TabBar(
          controller: _tabController,
          isScrollable: false,
          tabs: [
            for (final tab in tabs) Tab(text: tab),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
// hint for the to do task:Considering creating the different for for different tabs
            Center(
      child: ElevatedButton(
      onPressed: () {
    ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
    content: Text('Button pressed in ${tabs[0]} tab!'),
    ),
    );
    },
              child: Text(
                  "popcorn123",
                style: new TextStyle(
                  fontSize: 100,
                  color: Colors.green
                ),
              )
            ),
            ),
          Center(
            child:Column(
              children: [Image.network(
                'https://media.istockphoto.com/id/149325740/photo/belgian-shepherd-dog-puppy-5-months-old-standing.jpg?s=1024x1024&w=is&k=20&c=1AvXLVjVk_6c0ZJncFv89YBwOUP7S3Lz4ikhkzb8gCE=',
                width: 300,
                height: 200,
              ),
                TextField(
                  decoration: InputDecoration(
                    labelText: "Put stuff here but not too much my mac is slow"
                  ),
                )

              ],

    )

          ),
          Center(
            child: ElevatedButton(
    onPressed: () {
    ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
    content: Text('Button pressed in ${tabs[2]} tab!'),
    ),
    );
    },
    child: Text('Click me'),
            ),
          ),

          Center(
            child: ListView(
              children: const <Widget>[
                Card(
                  child: ListTile(
                    leading: Icon(Icons.ice_skating_outlined),
                    title: Text("ICE SKATE"),
                  ),
                ),
                Card(
                  child: ListTile(
                    leading: Icon(Icons.add_call),
                    title: Text("PHONE CALL"),
                  ),
                ),
                Card(
                  child: ListTile(
                    leading: Icon(Icons.abc),
                    title: Text("ALPHABET"),
                  ),
                )
              ],
            ),

            
          ),
        ],
      ),
    );
  }
}