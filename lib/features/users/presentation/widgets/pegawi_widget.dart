import 'package:flutter/material.dart';
import 'package:kepegawaian/core/constant/constant.dart';

class ProfilePegawai extends StatelessWidget {
  const ProfilePegawai({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          radius: 50,
          backgroundImage: NetworkImage(ApiEndpoints.profilePegawai),
        ),

        const SizedBox(height: 10.0),
        Container(
          padding: const EdgeInsets.all(12),
          margin: const EdgeInsets.only(),
          child: TextFormField(
            decoration: const InputDecoration(
              labelText: 'NIP',
              labelStyle: TextStyle(color: Colors.blueGrey),
              enabledBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: Colors.blueGrey),
              ),
            ),
          ),
        ),
        const SizedBox(height: 10.0),
        Container(
          padding: const EdgeInsets.all(12),
          margin: const EdgeInsets.only(),
          child: TextFormField(
            decoration: const InputDecoration(
              labelText: 'Nama Lengkap',
              labelStyle: TextStyle(color: Colors.blueGrey),
              enabledBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: Colors.blueGrey),
              ),
            ),
          ),
        ),
        const SizedBox(height: 10.0),
        Container(
          padding: const EdgeInsets.all(12),
          margin: const EdgeInsets.only(),
          child: TextFormField(
            decoration: const InputDecoration(
              labelText: 'Jabatan',
              labelStyle: TextStyle(color: Colors.blueGrey),
              enabledBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: Colors.blueGrey),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
