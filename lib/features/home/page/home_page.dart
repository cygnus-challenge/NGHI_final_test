import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../reputation/page/user_page.dart';
import '../controllers/user_controller.dart';
import '../controllers/user_state.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});


  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => UserController()..fetchTopUsers(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Top Reputation Users', style: TextStyle(
                                color: Colors.deepOrangeAccent,
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                              ),),
          backgroundColor: Colors.amberAccent,
        ),
        body: BlocBuilder<UserController, UserState>(
          builder: (context, state) {

            // 1. Loading
            if (state is UserLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            // 2. Erorr
            if (state is UserError) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.error, color: Colors.red, size: 50),
                    Text(state.message),
                  ],
                ),
              );
            }

            // 3. Success loaded data
            if (state is UserLoaded) {
              return ListView.separated(
                itemCount: state.users.length,
                separatorBuilder: (_, __) => const Divider(height: 1),
                itemBuilder: (context, index) {
                  final user = state.users[index];
                  return ListTile(
                    contentPadding: const EdgeInsets.all(10),
                    leading: CircleAvatar(
                      radius: 30,
                      backgroundImage: NetworkImage(user.profileImage),
                      backgroundColor: Colors.grey[200],
                    ),
                    title: Text(
                      user.displayName,
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('📍 ${user.location}'),
                        const SizedBox(height: 4),
                        Text(
                          'Reputation: ${user.reputation}',
                          style: TextStyle(
                            color: Colors.orange[800], 
                            fontWeight: FontWeight.bold
                          ),
                        ),
                      ],
                    ),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      // Go to User Page
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => UserPage(user: user),
                        ),
                      );
                    },
                  );
                },
              );
            }

            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}