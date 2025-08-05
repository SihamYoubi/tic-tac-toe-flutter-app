import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/game_provider.dart';
import '../provider/user_provider.dart';
import 'login_screen.dart';

class TicTacToeScreen extends StatelessWidget {
  const TicTacToeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = Provider.of<UserProvider>(context).user;
    final game = Provider.of<GameProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('Tic Tac Toe - Joueur: ${user?.login ?? ''}'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Provider.of<UserProvider>(context, listen: false).logout();
              game.reset();
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const LoginScreen()),
                    (route) => false,
              );
            },
          ),
        ],
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'Tour : ${game.xTurn ? 'X' : 'O'}',
            style: const TextStyle(fontSize: 20),
          ),
          const SizedBox(height: 20),
          GridView.builder(
            shrinkWrap: true,
            itemCount: 9,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3),
            itemBuilder: (_, index) {
              return GestureDetector(
                onTap: () => game.play(index),
                child: Container(
                  margin: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    border: Border.all(),
                    color: Colors.grey[200],
                  ),
                  child: Center(
                    child: Text(
                      game.board[index],
                      style: const TextStyle(fontSize: 36),
                    ),
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 20),
          if (game.winner.isNotEmpty) ...[
            Text(
              game.winner == 'Égalité'
                  ? 'Match nul !'
                  : 'Gagnant : ${game.winner}',
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: () => game.reset(),
              icon: const Icon(Icons.refresh),
              label: const Text('Rejouer'),
            ),
          ],
        ],
      ),
    );
  }
}
