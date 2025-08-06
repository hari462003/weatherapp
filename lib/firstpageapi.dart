import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart'as http;
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';

class FirstPage extends StatefulWidget {
  const FirstPage({super.key});

  @override
  State<FirstPage> createState() => _FirstPageState();
}

class _FirstPageState extends State<FirstPage> {
  final TextEditingController _citycontroller = TextEditingController(text: 'Search');
//Future fetchdata() async{
//final apicall =
//await http.get(Uri.parse('https://api.tomorrow.io/v4/weather/realtime?location=chennai&apikey=lfDTG82kytHR5wW3oektwo2S8G2Rd14W'));
//if(apicall.statusCode==200){
  //return json.decode(apicall.body);
//}else{
  //throw Exception('Refresh');
//}
//}
Future fetchdata() async {
  final city = _citycontroller.text.trim(); // Get the user input
  final url = Uri.parse(
      'https://api.tomorrow.io/v4/weather/realtime?location=$city&apikey=lfDTG82kytHR5wW3oektwo2S8G2Rd14W');

  final response = await http.get(url);

  if (response.statusCode == 200) {
    return json.decode(response.body);
  } else {
    throw Exception('City not found or error in API call');
  }
}
Future<void> _getCurrentLocationWeather() async{
  try {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw Exception('location service are disabled');
    }
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        throw Exception('location permission are denied');
      }
    }
    if (permission == LocationPermission.deniedForever) {
      throw Exception('location permission are permentanly denied ');
    }
    Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);
    List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude, position.longitude);
    if (placemarks.isNotEmpty) {
      String cityName = placemarks.first.locality ?? 'Unknown';

      setState(() {
        _citycontroller.text = cityName;

      });
    }
  } catch (e) {
    print('Error getting location : $e');
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Location error: $e')),
    );
  }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
appBar: AppBar(
  title: Text('Check the Weather'),
),
     // floatingActionButton: FloatingActionButton(onPressed: (){Navigator.push(context,MaterialPageRoute(builder:(context){return FirstPage();}));},child: Text('search'),),
      
      body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              TextFormField(
                controller: _citycontroller,
                decoration: InputDecoration(
                  labelText: 'Enter city',
                  border: OutlineInputBorder(),
                  suffixIcon: IconButton( icon: Icon(Icons.search),onPressed: (){setState(() {

                  });},),),),
              SizedBox(height : 10),
              ElevatedButton.icon(
                onPressed: _getCurrentLocationWeather,
                icon:Icon(Icons.my_location),
                label: Text(' Check Location  '),
              ),
              SizedBox( height: 20),
              Expanded(child:  Center(
                  child: FutureBuilder(
                      future: fetchdata(),
                      builder: (context,snapshot){
                        if(snapshot.connectionState== ConnectionState.waiting){
                          return CircularProgressIndicator();
                        }else if(snapshot.hasError){
                          return Text('refresh :${snapshot.error}');
                        } else{
                          Map a =snapshot.data as Map;
                          return Container(
                            child: Column(
                              children: [Card(color: Colors.red,
                                  child: Text('place:${a['location']['name']}')),
                                Container(
                                  child: Stack(
                                      children:[ ClipRRect(child:  Image.asset('assets/images/sun.png',fit: BoxFit.cover
                                        ,),),Positioned( bottom: 10,left:10,  child:Card(color: Colors.orange,
                                          child:Text('temperature;${a['data']['values']['temperature']}',)), ),]
                                  ),
                                ),
                                // Text('time:${a['data']['time']}'),

                                Card( color: Colors.yellow,
                                    child: Text('humidity:${a['data']['values']['humidity']}')),
                                Card(color: Colors.cyan,
                                    child: Text('time:${a['data']['time']}')),


                                // Image.asset('assets/images/sun.png'),
                                //mage.network('https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSxE-1BZSSG_YgRBV6WYbk3nQ5wpIPXiXiHHw&s'),
                              ],

                            ),
                          );



                        }
                      }
                  )
              ),
              ),
            ],
          )
      )
    );
  }
}

             //   image: DecorationImage(image: AssetImage('assets/images/all.jpeg'),
            //        fit: BoxFit.cover,

              //),
              //),
