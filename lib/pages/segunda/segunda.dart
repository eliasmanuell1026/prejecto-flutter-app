import 'package:exer_pages/pages/primeira/primeira.dart';
import 'package:exer_pages/pages/terceira.dart/terceira.dart';
import 'package:flutter/material.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tz;
import 'package:intl/intl.dart';
import 'package:intl/date_symbol_data_local.dart';

class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Segunda(),
      debugShowCheckedModeBanner: false,
    );
  }
}
class Segunda extends StatefulWidget {
  const Segunda({super.key});

  @override
  State<Segunda> createState() => _SegundaState();
}

class _SegundaState extends State<Segunda> {
  int botaoSelecionado = 1;

   String horaLAH = '';
   String horaLAM = '';
   String dia = '';
   String diaSemana = '';
   String mes = '';

  @override
  void initState() {
    super.initState();
    tz.initializeTimeZones();
    _atualizarHoras();
  }

  void _atualizarHoras() {
    final LA = tz.getLocation('America/Los_Angeles');
    final agoraLA = tz.TZDateTime.now(LA);
     if (!mounted) return;
    setState(() {
      horaLAH = DateFormat('HH').format(agoraLA);
      horaLAM = DateFormat('mm').format(agoraLA);
      diaSemana = DateFormat('EEE').format(agoraLA);
      dia = DateFormat('d').format(agoraLA);
      mes = DateFormat('MMM').format(agoraLA);
      
    });

    // Atualiza a cada minuto
    Future.delayed(const Duration(seconds: 60), _atualizarHoras);
  }



  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Color(0xFF4F4F4F4)
        ),
        padding: EdgeInsets.only(
          left: 20,
          right: 20,
          top: 60
        ),
        child: Column(
          children: [
            Container(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    // margin: EdgeInsets.symmetric(horizontal: 30),
                    padding: EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(100)
                    ),
                    
                    child: Icon(
                      Icons.access_time,
                      size: 30,
                      color: Colors.grey,
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 5, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(100)
                    ),
                    child: Row(
                      children: [
                        Padding(padding: EdgeInsets.only(left: 10)),
                        Text("12h",textAlign: TextAlign.center ,style: TextStyle(fontSize: 18,),),
                        const SizedBox(width: 14,),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 15, vertical: 5),
                          decoration: BoxDecoration(
                            color: Colors.black,
                            borderRadius: BorderRadius.circular(100),
                          ),
                          child: Text("24h", style: TextStyle(color: Colors.white ,fontSize: 18),),
                        )
                      ],
                    ),
                  )
                ],
              ),
            ),
            SizedBox(height: MediaQuery.sizeOf(context).height * .05,),
            Container(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    child: Column(
                      children: [
                        Text("$horaLAH", style: TextStyle(fontSize: 180, fontWeight: FontWeight.bold, height: 0.8),),
                        SizedBox(height: MediaQuery.sizeOf(context).height * .05),
                        Text("$horaLAM", style: TextStyle(fontSize: 180, fontWeight: FontWeight.bold, height: 0.8),),

                      ],
                    ),
                  ),
                  SizedBox(width: MediaQuery.sizeOf(context).width * (.1 ),),
                  Container(
                    child: Column(
                     mainAxisAlignment: MainAxisAlignment.start,
                     crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          padding: EdgeInsets.only(top: 20),
                        ),
                        Text("$diaSemana, \n$dia $mes", textAlign: TextAlign.start, style: TextStyle(color: Colors.black54, fontWeight: FontWeight.w600, fontSize: 33),),
                        SizedBox(height: MediaQuery.sizeOf(context).height * .06),
                        Container(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text("14", textAlign: TextAlign.start, style: TextStyle(color: Colors.black26, fontWeight: FontWeight.w600, fontSize: 35),),
                              Text("15", textAlign: TextAlign.start, style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600, fontSize: 35),),
                              Text("16", textAlign: TextAlign.start, style: TextStyle(color: Colors.black26, fontWeight: FontWeight.w600, fontSize: 35),)
                            ],
                          ),
                        )                        
                      ],
                    ),
                )
              ],
            ),
            ),
            Container(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    child: Row(
                      children: [
                        Text("Los", style: TextStyle(fontSize: 70, fontWeight: FontWeight.w600, height: 1),),
                        SizedBox(width: MediaQuery.sizeOf(context).width * .1,),
                        Container(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              RichText(
                                text: TextSpan(
                                  style: const TextStyle(
                                    color: Colors.black,
                                    fontSize: 19,
                                  ),
                                  children: [
                                    const TextSpan(text: 'Sun '),
                                    const WidgetSpan(
                                      alignment: PlaceholderAlignment.middle,
                                      child: Icon(
                                        Icons.wb_sunny,
                                        color: Colors.orange,
                                        size: 26,
                                      ),
                                    ),
                                    const TextSpan(text: ' : 10h 06m'),
                                  ],
                                ),
                              ),
                              Text("07:12 - 17:17", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),)
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text("Angeles, \nCalifornia, \nUSA", textAlign: TextAlign.left, style: TextStyle(fontSize: 70, fontWeight: FontWeight.w600, height: 1 ),)
                  
                ],
              ),
            )
          ],
        ),
        
      ),

      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(vertical: 30), 
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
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



