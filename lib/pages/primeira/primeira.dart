import 'dart:ffi';
import 'dart:math';
import 'dart:ui';

import 'package:exer_pages/models/city.dart';
import 'package:exer_pages/pages/segunda/segunda.dart';
import 'package:exer_pages/pages/terceira.dart/terceira.dart';
import 'package:flutter/material.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tz;
import 'package:intl/intl.dart' ;

class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: FirstPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class FirstPage extends StatefulWidget {
  const FirstPage({super.key});

  @override
  State<FirstPage> createState() => _FirstPageState();
}

class _FirstPageState extends State<FirstPage> {
  int botaoSelecionado = 0;

  String horaTokyo = '';
  String horaSydney = '';
  String horaLA = '';
  String horaNY = '';
  String horaLondon = '';
  
  

  @override
  void initState() {
    super.initState();
    tz.initializeTimeZones();
    _atualizarHoras();
  }

  void _atualizarHoras() {
    final Tokyo = tz.getLocation('Asia/Tokyo');
    final Sydney = tz.getLocation('Australia/Sydney');
    final LA = tz.getLocation('America/Los_Angeles');
    final NY = tz.getLocation('America/New_York');
    final london = tz.getLocation('Europe/London');
    

    final agoraTokyo = tz.TZDateTime.now(Tokyo);
    final agoraSydney = tz.TZDateTime.now(Sydney);
    final agoraLA = tz.TZDateTime.now(LA);
    final agoraNY = tz.TZDateTime.now(NY);
    final agoraLondon = tz.TZDateTime.now(london);
    

    setState(() {
      horaTokyo = DateFormat('HH:mm').format(agoraTokyo);
      horaSydney = DateFormat('HH:mm').format(agoraSydney);
      horaLA = DateFormat('HH:mm').format(agoraLA);
      horaNY = DateFormat('HH:mm').format(agoraNY);
      horaLondon = DateFormat('HH:mm').format(agoraLondon);
      
    });

    // Atualiza a cada minuto
    Future.delayed(const Duration(seconds: 60), _atualizarHoras);
  }

    void _modal() async {
      final selectedCity = await showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          backgroundColor: Colors.transparent,
          builder: (context) {
            return GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () {
                Navigator.of(context).pop(); 
              },
              child: Stack(
                children: [
                  Container(color: Colors.transparent),
                  Center(
                    child: FractionallySizedBox(
                      heightFactor: (0.5 + 0.05), 
                      widthFactor: 0.8,
                      child: GestureDetector(
                        onTap: () {}, 
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                                    Expanded(
                                    child: ListView(
                                      controller: ScrollController(),
                                      shrinkWrap: true,
                                      children: [
                                        for(var CitySelection in citySelections)
                                          Column(
                                            children: [
                                              Padding(
                                                padding: const EdgeInsets.symmetric(vertical: 1, horizontal: 8.0),
                                                child: ElevatedButton(
                                                onPressed: () {
                                                  // print(CitySelection.name);
                                                    Navigator.of(context).pop(
                                                      City(name: CitySelection.name, utc: CitySelection.utc)
                                                    );
                                                  },
                                                style: ElevatedButton.styleFrom(
                                                  backgroundColor: Colors.white,
                                                  elevation: 0,
                                                  padding: EdgeInsets.zero,
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius: BorderRadius.circular(20),
                                                  ),
                                                ),
                                                child:  Container(
                                                  height: 80,
                                                  width: 400,
                                                  decoration: BoxDecoration(
                                                    borderRadius: BorderRadius.circular(20),
                                                    border: Border.all(color: const Color.fromARGB(255, 226, 224, 224)),
                                                    color: const Color.fromARGB(255, 247, 246, 246),
                                                    ),
                                              
                                                    margin: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                                                    child: Row(
                                                      mainAxisAlignment: MainAxisAlignment.center,
                                                      crossAxisAlignment: CrossAxisAlignment.center,
                                                      children: [
                                                        Padding(
                                                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                                                          child: Column(
                                                            crossAxisAlignment: CrossAxisAlignment.start,
                                                            children: [
                                                              Text(CitySelection.utc, style: TextStyle(color: Colors.grey, fontSize: 15, fontWeight: FontWeight.w600),),
                                                              Text(CitySelection.name, style: TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.w700,),maxLines: 2,)
                                                            ],
                                                          ),
                                                        ),
                                                        SizedBox(width: 30,),
                                                        Padding(
                                                          padding: EdgeInsets.only(left: 20, right: 10),
                                                          child: Text(horaSydney, style: TextStyle(color: Colors.black ,fontSize: 20, fontWeight: FontWeight.w500),),
                                                        ),
                                                        Padding(
                                                          padding: const EdgeInsets.only(bottom: 45),
                                                          child: Transform(
                                                          alignment: Alignment.center,
                                                          transform: Matrix4.rotationY(3.1416), // 180° no eixo Y
                                                          child: const Icon(
                                                            Icons.nightlight_round,
                                                            size: 15,
                                                            color: Colors.amber,
                                                          ),
                                                          ),
                                                        )
                                                      ],
                                                    )
                                                    ),
                                                  ),
                                                  ),
                                                ],
                                              )
                                          ],
                                      ),
                                    )
                                    ]
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  );

                   if (selectedCity != null) {
                      setState(() {
                        cities.add(selectedCity);
                        citySelections.removeWhere((i) => i.name == selectedCity.name);
                        // citySelections.removeWhere((c) => c.utc == selectedCity.UTC);
                      });
                    }else if(citySelections.isEmpty){
                      setState(() {
                      Navigator.of(context).pop();
                        
                      });
                    }
                }

 @override
Widget build(BuildContext context) {
  return Scaffold(
    backgroundColor: Color(0xE7E7E7E7),
    body: Column(
        children: [
          Stack(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 25, vertical: 70),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
          
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Container(
                          width: 50,
                          height: 50,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            image:  DecorationImage(
                              image: AssetImage('images/estrada.jpeg'), 
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        Positioned(
                          left: 47,
                          child: Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              image: const DecorationImage(
                                image:  AssetImage('images/comida.jpeg'), 
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          left: 95,
                          child: Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              image: const DecorationImage(
                                image: AssetImage('images/ponte.jpeg'), 
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          left: 143,
                          child: Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              image: const DecorationImage(
                                image: AssetImage('images/pessoa.jpeg'), 
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          left: 192,
                          child: Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              image: const DecorationImage(
                                image: AssetImage('images/home.jpeg'), 
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          top: 80,
                          child: Text("World Time", style: TextStyle(color: Colors.black, fontSize: 50, fontWeight: FontWeight.w500),)
                        )
                      ],
                    ),
                    const SizedBox(width: 140),
                    Container(
                      width: 50,
                      height: 50,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 4,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                      
                      child: IconButton(
                        onPressed: () => {
                          if(citySelections.isNotEmpty){
                          _modal()
                        },
                        },
                        icon: const Icon(Icons.add, size: 22),
                      ),
                    ),
                  ],
                ),
              ), 
            ],
          ),
          SizedBox(height: MediaQuery.sizeOf(context).height * .03,),
          Expanded(
            child: ListView(children: [
                      
              for(var city in cities)
             Dismissible(
                key: Key(city.name),
                background: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        height: 100,
                        color: Colors.green,
                        child:  Align(
                            alignment: Alignment.centerLeft,
                            child: Padding(
                              padding: const EdgeInsets.only(right: 15.0, left: 10.0),
                              child: Icon(Icons.archive_outlined, color: Colors.white, size: 35,),
                            ),
                          ),
                      ),
                      Container(
                        height: 100,
                        color: Colors.red,
                          child: Align(
                            alignment: Alignment.centerRight,
                            child: Padding(
                              padding: const EdgeInsets.only(right: 10.0, left: 15.0),
                              child: Icon(Icons.delete, color: Colors.white, size: 35,),
                            ),
                          ),
                      ),
                    ],
                  )
                
                ),
                onDismissed: (direction) => setState(() {
                  if (direction == DismissDirection.startToEnd) {
                  cities.remove(city);
                  citySelections.add(CitySelection(name: city.name, utc: city.utc));
                   
                  } else if (direction == DismissDirection.endToStart) {
                    // print('Deletado ${city.name}');
                    cities.remove(city);
                  }
                }),
                    child: Container(
                      height: 100,
                      decoration: BoxDecoration(
                        border: Border.all(color: const Color.fromARGB(255, 226, 224, 224)),
                        // borderRadius: BorderRadius.circular(10),
                        color: const Color.fromARGB(255, 247, 246, 246),
                      ),
                      margin: EdgeInsets.symmetric(vertical: 8),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 23),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(city.utc, style: TextStyle(color: Colors.grey, fontSize: 15, fontWeight: FontWeight.w600),),
                                Text(city.name, style: TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.w700,),maxLines: 2,),
                              ],
                            ),
                          ),
                          SizedBox(width: 60,),
                          Padding(
                            padding: EdgeInsets.only(left: 20, right: 10),
                            child: Text(horaSydney, style: TextStyle(color: Colors.black,fontSize: 50, fontWeight: FontWeight.w500),),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(bottom: 45),
                            child: Transform(
                            alignment: Alignment.center,
                            transform: Matrix4.rotationY(3.1416), // 180° no eixo Y
                            child: const Icon(
                              Icons.nightlight_round,
                              size: 25,
                              color: Colors.amber,
                            ),
                            ),
                          )
                      ],
                    ),
                  ),
                ),
            ],),
          ),
         
          
        ],
      ),
    
      // Barra de navegação embaixo
        bottomNavigationBar: Container(
          padding: const EdgeInsets.symmetric(vertical: 30), 
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Botão 1
              GestureDetector(
                
                onTap: () {
                  setState(() {
                    botaoSelecionado = 0;
                  });
                  Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => FirstPage())
                  );
                },
                child: CircleAvatar(
                  radius: 25,
                  backgroundColor:
                      botaoSelecionado == 0 ? Colors.black : const Color.fromARGB(255, 226, 226, 226),
                  child: Icon(
                    Icons.search,
                    color: botaoSelecionado == 0 ? Colors.white : const Color.fromARGB(255, 131, 130, 130),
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
                    botaoSelecionado = 2;
                  });
                  Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => Terceira())
                  );
                },
                child: CircleAvatar(
                  radius: 25,
                  backgroundColor:
                      botaoSelecionado == 2 ? Colors.black : const Color.fromARGB(255, 226, 226, 226),
                  child: Icon(
                    Icons.public,
                    color: botaoSelecionado == 2 ? Colors.white : const Color.fromARGB(255, 131, 130, 130),
                  ),
                ),
              ),
            ],
          ),
        ),
    );
}
}
