import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:internet_conection/internet_connectivity_bloc.dart';
import 'package:internet_conection/main.dart';
import 'package:internet_conection/network_error_page.dart';

class RoutsScreen extends StatefulWidget {
  const RoutsScreen({super.key});

  @override
  State<RoutsScreen> createState() => _RoutsScreenState();
}

class _RoutsScreenState extends State<RoutsScreen> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<InternetConnectivityBloc, InternetConnectivityState>(
      builder: (context, state) {
        if (state is ConnectivityConnected) {
          return Internet();
        } else if (state is ConnectivityDisconnected) {
          return NetworkErrorPage();
        }
        return Container();
      },
    );
  }
}
