import 'package:flutter/material.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Data Pegawai"), actions: const []),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(10.0),
        child:
            // BlocBuilder<KepegawaianBloc, KepegawaianState>(
            //   builder: (context, state) {
            //     if (state is KepegawaianLoading) {
            //       return const Center(child: CircularProgressIndicator());
            //     } else if (state is KepegawaianLoaded) {
            //       return const ProfilePegawai();
            //     } else {
            //       return const Center(child: Text("Tidak ada data"));
            //     }
            //   },
            // ),
            GridView.builder(
              padding: EdgeInsets.zero,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                childAspectRatio: 1.0,
                crossAxisCount: 2,
                mainAxisSpacing: 6,
                crossAxisSpacing: 6,
              ),
              itemCount: 4,
              shrinkWrap: true,
              physics: const ScrollPhysics(),
              itemBuilder: (BuildContext context, int index) {
                return Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(12.0)),
                    color: Colors.grey[400],
                  ),

                  child: Center(
                    child: Column(
                      children: [
                        SizedBox(height: 10.0),
                        CircleAvatar(
                          radius: 50,
                          backgroundImage: NetworkImage(
                            "https://images.unsplash.com/photo-1511367461989-f85a21fda167?q=80&w=1631&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
                          ),
                        ),
                        const SizedBox(height: 10.0),
                        Text("NIP : 1234567890"),
                        SizedBox(height: 5),
                        Text("Nama Lengkap"),
                        SizedBox(height: 5),
                        Text("Jabatan"),
                      ],
                    ),
                  ),
                );
              },
            ),
      ),
    );
  }
}
