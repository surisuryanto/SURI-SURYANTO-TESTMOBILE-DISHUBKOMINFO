import 'package:bloc/bloc.dart';
import 'package:http/http.dart' as http;
import 'package:kepegawaian/core/constant/constant.dart';

import '../../data/models/pegawaimodel.dart';

part 'kepegawaian_event.dart';
part 'kepegawaian_state.dart';

class KepegawaianBloc extends Bloc<KepegawaianEvent, KepegawaianState> {
  KepegawaianBloc() : super(KepegawaianInitial()) {
    on<KepegawaianEvent>((event, emit) async {
      emit(KepegawaianLoading());
      var response = await http.get(
        Uri.parse(ApiEndpoints.getAllPegawai),
        headers: {"X-API-PEGAWAI": "TestRekrutmenIT2025"},
      );
      emit(KepegawaianLoaded(pegawai: [pegawaiModelFromJson(response.body)]));
    });
  }
}
