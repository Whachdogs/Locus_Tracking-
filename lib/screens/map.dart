import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';


class MapScreen extends StatefulWidget {

  const MapScreen({super.key});


  @override
  State<MapScreen> createState() => _MapScreenState();

}



class _MapScreenState extends State<MapScreen> {


  LatLng? currentPosition;


  @override
  void initState() {

    super.initState();

    getLocation();

  }



  Future<void> getLocation() async {


    bool serviceEnabled =
        await Geolocator.isLocationServiceEnabled();


    if (!serviceEnabled) {

      return;

    }



    LocationPermission permission =
        await Geolocator.checkPermission();



    if (permission == LocationPermission.denied) {


      permission =
          await Geolocator.requestPermission();


      if (permission == LocationPermission.denied) {

        return;

      }

    }



    if (permission == LocationPermission.deniedForever) {

      return;

    }



    Position position =
        await Geolocator.getCurrentPosition();



    setState(() {


      currentPosition = LatLng(

        position.latitude,

        position.longitude,

      );


    });


  }




  @override
  Widget build(BuildContext context) {


    return Scaffold(


      appBar: AppBar(

        title: const Text(
          "Map",
        ),

      ),



      body: currentPosition == null


          ? const Center(

              child: CircularProgressIndicator(),

            )



          : FlutterMap(


              options: MapOptions(


                initialCenter: currentPosition!,


                initialZoom: 16,

              ),



              children: [


                TileLayer(


                  urlTemplate:
                  "https://tile.openstreetmap.org/{z}/{x}/{y}.png",


                  userAgentPackageName:
                  "com.example.lotus_cipher",


                ),




                MarkerLayer(


                  markers: [


                    Marker(


                      point: currentPosition!,


                      width: 60,


                      height: 60,



                      child: const Icon(


                        Icons.location_pin,


                        color: Colors.red,


                        size: 60,


                      ),


                    ),


                  ],


                ),



              ],


            ),



    );


  }


}