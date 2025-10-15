part of 'internet_connectivity_bloc.dart';

class InternetConnectivityState extends Equatable {
  const InternetConnectivityState();

  @override
  List<Object> get props => [];
}

class ConnectivityInitial extends InternetConnectivityState {}

class ConnectivityConnected extends InternetConnectivityState {}

class ConnectivityDisconnected extends InternetConnectivityState {}
