import 'package:flutter/material.dart';
import 'package:practice/custom_button.dart';

class BasketBallScreen extends StatefulWidget {

  const BasketBallScreen({super.key});

  @override
  State<BasketBallScreen> createState() => _BasketBallScreenState();
}

class _BasketBallScreenState extends State<BasketBallScreen> {
  int teamAScore = 0;

  int teamBScore = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orangeAccent,
        title: Text('BasketBall Points Counter',style: TextStyle(
          color: Colors.white
        ),
        ),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
                Column(
                children: [
                  Text('Team A',style: TextStyle(fontSize: 40),),
                 SizedBox(height: 40,),
                  Text(teamAScore.toString(),style: TextStyle(fontSize: 80,fontWeight: FontWeight.bold,)),
                SizedBox(height: 40,),

                  CustomButton(btnText: 'Add 1 point', onPressed: (){
                    setState(() {
                     teamAScore+=1;
                    });
                  }),
                  SizedBox(height: 20,),
                  CustomButton(btnText: 'Add 2 points', onPressed: (){
                    setState(() {
                     teamAScore+=2;
                    });
                  }),
                  SizedBox(height: 20,),
                  CustomButton(btnText: 'Add 3 points', onPressed: (){
                    setState(() {
                     teamAScore+=3;
                    });
  })
              ],
              ),
              SizedBox(height: 400,child: VerticalDivider(thickness: 4,color: Colors.black,)),
                Column(
                children: [
                  Text('Team B',style: TextStyle(fontSize: 40),),
                 SizedBox(height: 40,),
                  Text(teamBScore.toString(),style: TextStyle(fontSize: 80,fontWeight: FontWeight.bold,)),
                SizedBox(height: 40,),

                  CustomButton(btnText: 'Add 1 point', onPressed: (){
                    setState(() {
                     teamBScore+=1;
                    });
                  }),
                  SizedBox(height: 20,),
                  CustomButton(btnText: 'Add 2 points', onPressed: (){
                    setState(() {
                     teamBScore+=2;
                    });
                  }),
                  SizedBox(height: 20,),
                  CustomButton(btnText: 'Add 3 points', onPressed: (){
                    setState(() {
                     teamBScore+=3;
                    });
  })
              ],
              ),
            ],
          ),
         CustomButton(btnText: 'Reset', onPressed: (){
          setState(() {
            teamAScore = 0;
            teamBScore = 0;
          });
         })
        ],
      ),
    );
  }
}