part of 'internet_connectivity_bloc.dart';

sealed class InternetConnectivityEvent extends Equatable {
  const InternetConnectivityEvent();
  @override
  List<Object?> get props => [];
}

class ConnectivityStatusChanged extends InternetConnectivityEvent {
  final bool isConnected;
  const ConnectivityStatusChanged(this.isConnected);

  @override
  List<Object?> get props => [isConnected];
}

class ConnectivityListen extends InternetConnectivityEvent {}
