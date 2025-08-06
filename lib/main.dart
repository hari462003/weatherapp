import 'package:flutter/material.dart';
import 'package:http/http.dart'as http;
import 'package:weather/firstpageapi.dart';
import 'package:weather/weatherpage%20.dart';
import 'package:animated_splash_screen/animated_splash_screen.dart';
void main(){
  runApp(Climate());
}

class Climate extends StatelessWidget {
  const Climate({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: AnimatedSplashScreen(splash: Icons.cloud_circle,
          nextScreen: MyHomePage(),
        splashTransition: SplashTransition.fadeTransition,
        backgroundColor: Colors.blueGrey,
        duration: 3000,
      ),
    );

  }
}
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override

  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Container(
          decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage('assets/images/skys.jpg'),
          fit: BoxFit.cover,
          ),
          ),
          child: Center(
            child: Column( mainAxisAlignment: MainAxisAlignment.center,
                children: [
               // TextButton(onPressed: (){Navigator.push(context, MaterialPageRoute(builder: (context){ return FirstPage();}));},
            //child: Text('weather check')),
                 // TextButton(onPressed: (){Navigator.push(context,MaterialPageRoute(builder: (context){return FirstPage();}));}, child: T)
                FloatingActionButton (backgroundColor: Colors.transparent,foregroundColor: Colors.yellow,
                  onPressed: (){Navigator.push(context, MaterialPageRoute(builder: (context){return FirstPage();}));},child: Text(' weather',style: TextStyle(fontStyle: FontStyle.normal,color: Colors.black), ), )
                  //TextButton(onPressed: (){Navigator.push(context,MaterialPageRoute(builder: (Conttext){return  SecondPage();}));}, child: Text('CLIMATE')),
                ]


                ),
          ),
        ),
    );
}

}

