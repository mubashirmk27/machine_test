import 'package:flutter_bloc/flutter_bloc.dart';

import '../models/image_model.dart';
import '../services/image_service.dart';
import 'image_event.dart';
import 'image_state.dart';

class ImageBloc extends Bloc<ImageEvent, ImageState> {
  final ImageService imageService;

  ImageBloc(this.imageService) : super(ImageInitial()) {
    on<FetchImages>((event, emit) async {
      emit(ImageLoading());

      try {
        final List<ImageModel> images =
            await imageService.fetchImages();

        emit(ImageLoaded(images));
      } catch (e) {
        emit(ImageError(e.toString()));
      }
    });
  }
}