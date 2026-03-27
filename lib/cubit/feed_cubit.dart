import 'package:crypto_bloc/crypto_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:crypto_bloc/cubit/feed_state.dart';

class FeedCubit extends Cubit<FeedState> {
  final CryptoRepository cryptoRepository;

  FeedCubit(this.cryptoRepository) : super(const FeedState());

  Future<void> loadFeed() async {
    emit(state.copyWith(isLoading: true, error: null));

    try {
      final data = await cryptoRepository.fetchCryptoData();
      emit(state.copyWith(feedItems: data, isLoading: false));
    } catch (e) {
      emit(state.copyWith(error: 'Ошибка загрузки', isLoading: false));
    }
  }
}
