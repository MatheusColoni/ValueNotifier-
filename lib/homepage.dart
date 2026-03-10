import 'package:flutter/material.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

 

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;
 bool isOn = true;

 ValueNotifier<int> counterNotifier = ValueNotifier(0);

  void _incrementCounter() {
    setState(() {
    _counter++;
    });
  }

  void _incrementNotifier() {
    counterNotifier.value++;
  }


  @override
  Widget build(BuildContext context) {
  
    return Scaffold(
      appBar: AppBar(
      backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      title: Text(widget.title),
      ),
      body: Center(
      child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
     const Text('Clicou no botão'),
     Text(
    '$_counter',
     style: Theme.of(context).textTheme.headlineMedium,
     ),

     




     //*Switch ligado (true) - usa o valuenotifier
     //*Switch desligado (false) - usa o setState
     
     
     Switch(
      value: isOn,
      onChanged: (value) {
        setState((){
      isOn = value;
       
        });
      },
     ),

ValueListenableBuilder<int>(
  valueListenable: counterNotifier,
  builder: (context, value, child){
    return Text(
      'Notifier Counter: $value', 
      style: Theme.of(context).textTheme.headlineMedium,
    );
  },
),








  
          ],
        ),
      ),
      
      
      floatingActionButton: FloatingActionButton(
        onPressed: isOn ?_incrementNotifier : _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
