import 'package:bloc_clean/blocs/internetblocs/internet_bloc.dart';
import 'package:bloc_clean/blocs/internetblocs/internet_state.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class login_Page extends StatelessWidget {
  const login_Page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<InternetBloc, InternetState>(
        listener: (context, state) {
          if(state is InternetGainedState){
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Internet Connected"),
            backgroundColor: Colors.green,)
          );// TODO: implement listener
          }
          else if(state is InternetLostState){
            ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Internet Not Connected"),
                  backgroundColor: Colors.red,)
            );// TODO: implement listener
          }
        },
        builder: (context, state) {
       if (state is InternetGainedState){
         return Center(child: Text("Connected"));
       }else{
         return Center(child: Text("Not Connected"));
       }
        },
      ),
    );
  }
}
