import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:points_calculator/points_bloc/points_cubit.dart';
import 'package:points_calculator/points_bloc/points_state.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => PointsCubit(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: MyPage(),
      ),
    );
  }
}

class MyPage extends StatelessWidget {
  MyPage({super.key});
  late PointsCubit pointsCubit;

  @override
  Widget build(BuildContext context) {
    //Object Cubit
    pointsCubit = context.read<PointsCubit>();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        title: Text(
          "Points Calculator",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            flex: 4,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Column(
                      children: [
                        Text(
                          "Team A",
                          style: TextStyle(fontSize: 45),
                        ),
                        BlocConsumer<PointsCubit, PointsState>(
                          builder: (BuildContext context, PointsState state) {
                            return Text(
                              '${pointsCubit.teamAScore}',
                              style: TextStyle(fontSize: 60),
                            );
                          },
                          listener: (BuildContext context, PointsState state) {
                            if (state is IncrementTeamAPointState) {
                              //
                              //
                              //
                              //
                              print('Team A Point is increase');
                            }
                            if (state is IncrementTeamBPointState) {
                              print('Team B Point is increase');
                            }
                            if (state is ResetState) {
                              print('Points Cleared');
                            }
                          },
                        ),
                      ],
                    ),
                    //returnType funName (){}
                    // (){} Anonymous Function
                    Column(
                      children: [
                        MaterialButton(
                          onPressed: () {
                            pointsCubit.incrementTeamA(additionalScore: 1);
                          },
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          color: Colors.teal,
                          minWidth: 150,
                          height: 50,
                          child: Text(
                            'Increment 1',
                            style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        MaterialButton(
                          onPressed: () {
                            pointsCubit.incrementTeamA(additionalScore: 2);
                          },
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          color: Colors.teal,
                          minWidth: 150,
                          height: 50,
                          child: Text(
                            'Increment 2',
                            style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        MaterialButton(
                          onPressed: () {
                            pointsCubit.incrementTeamA(additionalScore: 3);
                          },
                          color: Colors.teal,
                          minWidth: 150,
                          height: 50,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Text(
                            'Increment 3',
                            style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                VerticalDivider(
                  color: Colors.grey,
                  indent: 400,
                  endIndent: 100,
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Column(
                      children: [
                        Text(
                          "Team B",
                          style: TextStyle(fontSize: 45),
                        ),
                        BlocBuilder<PointsCubit, PointsState>(
                          builder: (BuildContext context, PointsState state) {
                            return Text(
                              '${pointsCubit.teamBScore}',
                              style: TextStyle(fontSize: 60),
                            );
                          },
                        ),
                      ],
                    ),
                    //returnType funName (){}
                    // (){} Anonymous Function
                    Column(
                      children: [
                        MaterialButton(
                          onPressed: () {
                            pointsCubit.incrementTeamB(additionalScore: 1);
                          },
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          color: Colors.teal,
                          minWidth: 150,
                          height: 50,
                          child: Text(
                            'Increment 1',
                            style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        MaterialButton(
                          onPressed: () {
                            pointsCubit.incrementTeamB(additionalScore: 2);
                          },
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          color: Colors.teal,
                          minWidth: 150,
                          height: 50,
                          child: Text(
                            'Increment 2',
                            style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        MaterialButton(
                          onPressed: () {
                            pointsCubit.incrementTeamB(additionalScore: 3);
                          },
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          color: Colors.teal,
                          minWidth: 150,
                          height: 50,
                          child: Text(
                            'Increment 3',
                            style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 15.0),
            child: MaterialButton(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              onPressed: () {
                pointsCubit.reset();
              },
              color: Colors.teal,
              minWidth: 150,
              height: 50,
              child: Text(
                'Reset',
                style:
                    TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
