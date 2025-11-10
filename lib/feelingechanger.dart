import 'package:flutter/material.dart';
class feelingchange extends StatefulWidget{
  const feelingchange({super.key });

  @override
State<feelingchange> createState() => _feelingchangeState();

}
class _feelingchangeState extends State<feelingchange>{
  String emoje= "❓";
  int happyCount= 0;
  int sadCount=0;
  int angryCount=0;

  void setfeeling (String feeling ) {
    setState(() {
      if (feeling == 'happy') {
        emoje = '😊';
        happyCount++;

      } else if (feeling == 'sad') {
        emoje = '😞';
        sadCount++;

      } else {
        emoje = '😡';
        angryCount++;
      }
    });
  }
    void resetstate(){
      setState(() {
        emoje= "❓";
        happyCount= 0;
        sadCount=0;
         angryCount=0;


      });
    }
    @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "How do you feel Today ",
            style:TextStyle(fontSize: 30,fontWeight: FontWeight.bold) ,
          ),SizedBox(height: 20,),

        Text(
          emoje,
          style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold),
        ),
      SizedBox(height: 20,),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
           IconButton(onPressed: ()=>setfeeling("sad"), icon: Text("sad",style: TextStyle(fontSize: 20),
           ),),
            IconButton(onPressed: ()=>setfeeling("happy"), icon: Text("happy",style: TextStyle(fontSize: 20),
      ),),
            IconButton(onPressed: ()=>setfeeling("angry"), icon: Text("angry",style: TextStyle(fontSize: 20),
              ),), ],

        ),
      const SizedBox(height: 20),
      ElevatedButton(
        onPressed: resetstate,
        child: const Text("Reset"),
      ),
        const SizedBox(height: 20),

        // 🟣 Show counts
        Text(
          "Happy: $happyCount | Sad: $sadCount | Angry: $angryCount",
          style: const TextStyle(fontSize: 18),
        ),
      ],
    ),
    );

    }
}

