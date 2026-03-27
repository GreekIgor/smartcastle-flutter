import 'package:crypto_bloc/models/crypto_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'feed_state.freezed.dart';

@freezed
abstract class FeedState with _$FeedState {
  const factory FeedState({
    @Default([]) List<CryptoModel> feedItems,
    @Default(false) bool isLoading,
    String? error,
  }) = _FeedState;
}
