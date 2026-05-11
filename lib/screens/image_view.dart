import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shimmer/shimmer.dart';

import '../models/image_model.dart';

class ImageviewScreen extends StatelessWidget {
  final ImageModel image;

  const ImageviewScreen({
    super.key,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      body: Stack(
        children: [

          /// IMAGE
          Positioned.fill(
            child: Hero(
              tag: image.id,

              child: InteractiveViewer(
                minScale: 1,
                maxScale: 4,

                child: CachedNetworkImage(
                  imageUrl: image.downloadUrl,
                  fit: BoxFit.cover,
                  width: double.infinity,

                  placeholder: (context, url) =>
                      Shimmer.fromColors(
                    baseColor: Colors.grey.shade900,
                    highlightColor: Colors.grey.shade800,

                    child: Container(
                      color: Colors.black,
                    ),
                  ),

                  errorWidget: (context, url, error) =>
                      const Center(
                    child: Icon(
                      Icons.error,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ),

          /// DARK OVERLAY
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,

                  colors: [
                    Colors.black.withOpacity(0.5),
                    Colors.transparent,
                    Colors.black.withOpacity(0.85),
                  ],
                ),
              ),
            ),
          ),

          /// BACK BUTTON
          Positioned(
            top: 30,
            left: 20,

            child: GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },

              child: Container(
                padding: const EdgeInsets.all(10),

                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.4),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.white24,
                  ),
                ),

                child: const Icon(
                  Icons.arrow_back_ios_new,
                  color: Colors.white,
                  size: 18,
                ),
              ),
            ),
          ),

          Positioned(
            left: 20,
            right: 20,
            bottom: 35,

            child: Container(
              padding: const EdgeInsets.all(18),

              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.08),

                borderRadius: BorderRadius.circular(24),

                border: Border.all(
                  color: Colors.white10,
                ),
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,

                children: [

                  Text(
                    image.author,

                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const SizedBox(height: 14),

                  Row(
                    children: [

                      const Icon(
                        Icons.photo_size_select_large,
                        color: Colors.white70,
                        size: 18,
                      ),

                      const SizedBox(width: 8),

                      Text(
                        '${image.width} x ${image.height}',

                        style: GoogleFonts.poppins(
                          color: Colors.white70,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),

                  Row(
                    children: [

                      const Icon(
                        Icons.zoom_in,
                        color: Colors.white70,
                        size: 18,
                      ),

                      const SizedBox(width: 8),

                      Text(
                        'Pinch to Zoom',

                        style: GoogleFonts.poppins(
                          color: Colors.white70,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}