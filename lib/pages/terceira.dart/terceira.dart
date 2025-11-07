import 'package:flutter/material.dart';
import 'package:exer_pages/pages/primeira/primeira.dart';
import 'package:exer_pages/pages/segunda/segunda.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart' as latlng;



class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Terceira(),
      debugShowCheckedModeBanner: false,
    );
  }

}

class Terceira extends StatefulWidget {
  const Terceira({super.key});

  @override
  State<Terceira> createState() => _TerceiraState();
}

TileLayer get openMap => TileLayer(
   urlTemplate:
    'https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png',
    subdomains: const ['a', 'b', 'c'],
    userAgentPackageName: 'dev.fleaflet.flutter_map.example',
);

class _TerceiraState extends State<Terceira> {
    int botaoSelecionado = 0;

    Widget content(){
      return FlutterMap(
        options: MapOptions(
          initialCenter: latlng.LatLng(-8.8383, 13.2344),
          initialZoom: 11,
          interactionOptions: const InteractionOptions(
            flags: ~InteractiveFlag.doubleTapDragZoom
          )
        ),
        children: [
          openMap,
          MarkerLayer(
            markers: [
              Marker(
                point: latlng.LatLng(-8.7983, 13.2599),
                width: 60,
                height: 60,
                alignment: Alignment.centerLeft,
                child: GestureDetector(
                  onTap: () => {},
                  child:  Icon(
                    Icons.location_pin,
                    size: 50,
                    color: Colors.red,
                  ),
                )
              ),
              Marker(
                point: latlng.LatLng(-8.90337, 13.2599),
                width: 60,
                height: 60,
                alignment: Alignment.centerLeft,
                child: GestureDetector(
                  onTap: () => {},
                  child:  Icon(
                    Icons.location_pin,
                    size: 50,
                    color: Colors.red,
                  ),
                )
              )
            ],
          )

        ],
      );
    }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          content(),

          Positioned(
            bottom: 40,
            left: 20,
            right: 20,
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.6),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Column(
                    children: [
                      Text(
                        'UTC+1',
                        style: TextStyle(color: Color.fromARGB(255, 212, 212, 212), fontSize: 18, fontWeight: FontWeight.w600),
                      ),
                      Text(
                        'Algiers',
                        style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Text(
                        '17:40',
                        style: TextStyle(color: Colors.white, fontSize: 40, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(width: 8),
                      Icon(Icons.wb_sunny, color: Colors.yellow, size: 24,),
                    ],
                  ),
                ],
              )
            ),  
          )]
        ),
     
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(vertical: 30), 
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Botão 1
            GestureDetector(
              
              onTap: () {
                setState(() {
                  botaoSelecionado = 2;
                });
                Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => FirstPage())
                );
              },
              child: CircleAvatar(
                radius: 25,
                backgroundColor:
                    botaoSelecionado == 2 ? Colors.black : const Color.fromARGB(255, 226, 226, 226),
                child: Icon(
                  Icons.search,
                  color: botaoSelecionado == 2 ? Colors.white : const Color.fromARGB(255, 131, 130, 130),
                ),
              ),
            ),

            GestureDetector(
              onTap: () {
                setState(() {
                  botaoSelecionado = 1;
                });
                Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => Segunda())
                );
              },
              child: CircleAvatar(
                radius: 25,
                backgroundColor:
                    botaoSelecionado == 1 ? Colors.black : const Color.fromARGB(255, 226, 226, 226),
                child: Icon(
                  Icons.access_time,
                  color: botaoSelecionado == 1 ? Colors.white : const Color.fromARGB(255, 131, 130, 130),
                ),
              ),
            ),

            GestureDetector(
              onTap: () {
                setState(() {
                  botaoSelecionado = 0;
                });
                Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => Terceira())
                );
              },
              child: CircleAvatar(
                radius: 25,
                backgroundColor:
                    botaoSelecionado == 0 ? Colors.black : const Color.fromARGB(255, 226, 226, 226),
                child: Icon(
                  Icons.public,
                  color: botaoSelecionado == 0 ? Colors.white : const Color.fromARGB(255, 131, 130, 130),
                ),
              ),
            ),
          ],
        ),
      )
    );
  }
}