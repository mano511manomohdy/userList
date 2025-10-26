import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_list/features/UserList/Presentation/controller/cubit/user_cubit_cubit.dart';
import 'package:user_list/features/UserList/Presentation/controller/cubit/user_cubit_state.dart';

class UsersScreen extends StatelessWidget {
  const UsersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => UsersCubit()..fetchUsers(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Users List'),
          actions: [
            IconButton(
              icon: const Icon(Icons.refresh),
              onPressed: () {
                context.read<UsersCubit>().fetchUsers();
              },
            ),
          ],
        ),
        body: BlocBuilder<UsersCubit, UsersState>(
          builder: (context, state) {
            if (state is UsersLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is UsersSuccess) {
              final users = state.users;
              return ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: users.length,
                itemBuilder: (context, index) {
                  final user = users[index];
                  final initials = user.name.isNotEmpty
                      ? user.name.split(' ').map((e) => e[0]).take(2).join()
                      : '?';
                  return Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 5,
                    margin: const EdgeInsets.symmetric(vertical: 10),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: Colors.blue.shade600,
                        child: Text(
                          initials.toUpperCase(),
                          style: const TextStyle(color: Colors.white),
                        ),
                      ),
                      title: Text(
                        maxLines: 1,
                        user.name,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(maxLines: 1, user.email),
                          const SizedBox(height: 2),
                          Text(
                            maxLines: 1,
                            user.company,
                            style: const TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),
                      trailing: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.blue.shade100,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          user.city,
                          style: const TextStyle(color: Colors.blue),
                        ),
                      ),
                    ),
                  );
                },
              );
            } else if (state is UsersFailure) {
              return Center(
                child: Text(
                  '❌ Failed: ${state.error}',
                  textAlign: TextAlign.center,
                ),
              );
            } else {
              return const SizedBox();
            }
          },
        ),
      ),
    );
  }
}
