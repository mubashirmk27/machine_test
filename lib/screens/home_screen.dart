import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_machinetest/bloc/image_event.dart';
import 'package:shimmer/shimmer.dart';

import '../bloc/image_bloc.dart';
import '../bloc/image_state.dart';
import '../widgets/image_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Picsum Gallery',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
        ),
        centerTitle: true,
      ),
      body: BlocBuilder<ImageBloc, ImageState>(
  builder: (context, state) {

    /// LOADING
    if (state is ImageLoading) {
      return GridView.builder(
        padding: const EdgeInsets.all(12),

        itemCount: 6,

        gridDelegate:
            const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.9,
        ),

        itemBuilder: (context, index) {
          return Shimmer.fromColors(
            baseColor: Colors.grey.shade900,
            highlightColor: Colors.grey.shade800,

            child: Container(
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(24),
              ),
            ),
          );
        },
      );
    }

    /// ERROR
    if (state is ImageError) {
      return Center(
        child: Text(state.message),
      );
    }

    /// LOADED
    if (state is ImageLoaded) {
      return RefreshIndicator(
        onRefresh: () async {
          context.read<ImageBloc>().add(
                FetchImages(),
              );
        },

        child: GridView.builder(
          padding: const EdgeInsets.all(12),

          itemCount: state.images.length,

          gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.9,
          ),

          itemBuilder: (context, index) {
            return ImageCard(
              image: state.images[index],
            );
          },
        ),
      );
    }

    return const SizedBox();
  },
),
    );
  }
}
