part of 'kepegawaian_bloc.dart';

abstract class KepegawaianState {}

class KepegawaianInitial extends KepegawaianState {}

class KepegawaianLoading extends KepegawaianState {}

class KepegawaianLoaded extends KepegawaianState {
  final List<PegawaiModel> pegawai;
  KepegawaianLoaded({required this.pegawai});
}

class KepegawaianError extends KepegawaianState {
  final String message;
  KepegawaianError(this.message);
}
