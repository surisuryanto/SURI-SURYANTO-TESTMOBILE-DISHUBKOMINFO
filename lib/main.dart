import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kepegawaian/features/users/presentation/bloc/kepegawaian_bloc.dart';
import 'package:kepegawaian/features/users/presentation/pages/main_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<KepegawaianBloc>(
          create: (context) => KepegawaianBloc()..add(GetAllPegawai()),
        ),
      ],
      child: MaterialApp(
        title: 'Test Suri suryanto Demo',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        home: const MainPage(),
      ),
    );
  }
}
