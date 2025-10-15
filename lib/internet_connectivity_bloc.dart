import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:equatable/equatable.dart';

part 'internet_connectivity_event.dart';
part 'internet_connectivity_state.dart';

class InternetConnectivityBloc
    extends Bloc<InternetConnectivityEvent, InternetConnectivityState> {
  late StreamSubscription<List<ConnectivityResult>> _connectivitySubscription;

  InternetConnectivityBloc() : super(ConnectivityInitial()) {
    on<ConnectivityStatusChanged>(_onConnectivityStatusChanged);
    on<ConnectivityListen>(_onConnectivityListen);
    add(ConnectivityListen());
  }

  FutureOr<void> _onConnectivityStatusChanged(
    ConnectivityStatusChanged event,
    Emitter<InternetConnectivityState> emit,
  ) {
    if (event.isConnected) {
      emit(ConnectivityConnected());
    } else {
      emit(ConnectivityDisconnected());
    }
  }

  FutureOr<void> _onConnectivityListen(
    ConnectivityListen event,
    Emitter<InternetConnectivityState> emit,
  ) {
    _connectivitySubscription = Connectivity().onConnectivityChanged.listen((
      List<ConnectivityResult> result,
    ) {
      if (result.contains(ConnectivityResult.none)) {
        // print("object==> ${result.toString()}");
        add(const ConnectivityStatusChanged(false));
      } else {
        add(const ConnectivityStatusChanged(true));
      }
    });
  }

  @override
  Future<void> close() {
    _connectivitySubscription.cancel();
    return super.close();
  }
}
