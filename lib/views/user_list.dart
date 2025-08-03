import 'package:crud/components/users_tile.dart';

import 'package:crud/provider/users.dart';
import 'package:crud/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class UserList extends StatelessWidget {
  const UserList({super.key});

  @override
  Widget build(BuildContext context) {
    final Users users = Provider.of(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red.shade400,
        title: Text('Lista de Usuarios'),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.of(context).pushNamed(AppRoutes.USER_FORM);
            },
            icon: Icon(Icons.add, color: Colors.black),
          ),
        ],
      ),
      body: ListView.builder(
        itemBuilder: (ctx, i) => UsersTile(users.byIndex(i)),
        itemCount: users.count,
      ),
    );
  }
}
