import 'package:crypto_bloc/cubit/feed_cubit.dart';
import 'package:crypto_bloc/cubit/feed_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FeedScreen extends StatelessWidget {
  const FeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Crypto Feed'),
      ),
      body: BlocBuilder<FeedCubit, FeedState>(
        builder: (context, state) {
          if (state.isLoading && state.feedItems.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.error != null) {
            return Center(
              child: Text('Ошибка: ${state.error}'),
            );
          }

          if (state.feedItems.isEmpty) {
            return const Center(
              child: Text('Нет данных'),
            );
          }

          return RefreshIndicator(
            onRefresh: () => context.read<FeedCubit>().loadFeed(),
            child: ListView.builder(
              itemCount: state.feedItems.length,
              itemBuilder: (context, index) {
                final item = state.feedItems[index];
                final percentChange = double.tryParse(item.percentChange24h) ?? 0;
                
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  child: ListTile(
                    title: Text(item.name),
                    subtitle: Text('\$${item.priceUsd}'),
                    trailing: Text(
                      '${item.percentChange24h}%',
                      style: TextStyle(
                        color: percentChange >= 0 ? Colors.green : Colors.red,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
