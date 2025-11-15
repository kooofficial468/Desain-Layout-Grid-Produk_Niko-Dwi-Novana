import 'package:flutter/material.dart';
import '../models/shoe_model.dart';

class ShoeCard extends StatefulWidget {
  final ShoeModel shoe;
  final bool isCompact;

  const ShoeCard({
    Key? key,
    required this.shoe,
    this.isCompact = false,
  }) : super(key: key);

  @override
  State<ShoeCard> createState() => _ShoeCardState();
}

class _ShoeCardState extends State<ShoeCard> {
  bool _isFavorite = false;
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Melihat detail ${widget.shoe.name}'),
              duration: const Duration(milliseconds: 800),
              behavior: SnackBarBehavior.floating,
              backgroundColor: const Color(0xFF6366F1),
            ),
          );
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          transform: Matrix4.identity()..scale(_isHovered ? 1.03 : 1.0),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: _isHovered 
                    ? Colors.black.withOpacity(0.15)
                    : Colors.black.withOpacity(0.08),
                blurRadius: _isHovered ? 20 : 10,
                offset: Offset(0, _isHovered ? 8 : 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Image Section with Badges
              Expanded(
                flex: 6,
                child: Stack(
                  children: [
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: widget.shoe.bgColor,
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(16),
                          topRight: Radius.circular(16),
                        ),
                      ),
                      child: Center(
                        child: Text(
                          widget.shoe.image,
                          style: TextStyle(fontSize: widget.isCompact ? 48 : 60),
                        ),
                      ),
                    ),
                    // Discount Badge
                    if (widget.shoe.discount != null)
                      Positioned(
                        top: widget.isCompact ? 8 : 12,
                        left: widget.isCompact ? 8 : 12,
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: widget.isCompact ? 8 : 10,
                            vertical: widget.isCompact ? 4 : 6,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFEF4444),
                            borderRadius: BorderRadius.circular(8),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFFEF4444).withOpacity(0.4),
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Text(
                            widget.shoe.discount!,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: widget.isCompact ? 10 : 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    // New Badge
                    if (widget.shoe.isNew)
                      Positioned(
                        top: widget.isCompact ? 8 : 12,
                        left: widget.isCompact ? 8 : 12,
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: widget.isCompact ? 8 : 10,
                            vertical: widget.isCompact ? 4 : 6,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF10B981),
                            borderRadius: BorderRadius.circular(8),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFF10B981).withOpacity(0.4),
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Text(
                            'NEW',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: widget.isCompact ? 10 : 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    // Favorite Button
                    Positioned(
                      top: widget.isCompact ? 8 : 12,
                      right: widget.isCompact ? 8 : 12,
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            _isFavorite = !_isFavorite;
                          });
                        },
                        child: Container(
                          padding: EdgeInsets.all(widget.isCompact ? 6 : 8),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Icon(
                            _isFavorite ? Icons.favorite : Icons.favorite_border,
                            size: widget.isCompact ? 16 : 18,
                            color: _isFavorite ? const Color(0xFFEF4444) : Colors.grey[600],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // Content Section
              Expanded(
                flex: 4,
                child: Padding(
                  padding: EdgeInsets.all(widget.isCompact ? 10 : 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Brand
                          Text(
                            widget.shoe.brand.toUpperCase(),
                            style: TextStyle(
                              fontSize: widget.isCompact ? 10 : 11,
                              color: Colors.grey[600],
                              fontWeight: FontWeight.w600,
                              letterSpacing: 0.8,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          SizedBox(height: widget.isCompact ? 2 : 4),
                          // Product Name
                          Text(
                            widget.shoe.name,
                            style: TextStyle(
                              fontSize: widget.isCompact ? 13 : 14,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xFF1A1A1A),
                              height: 1.2,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          SizedBox(height: widget.isCompact ? 4 : 6),
                          // Rating
                          Row(
                            children: [
                              Icon(
                                Icons.star,
                                size: widget.isCompact ? 12 : 14,
                                color: const Color(0xFFFBBF24),
                              ),
                              const SizedBox(width: 4),
                              Text(
                                widget.shoe.rating.toString(),
                                style: TextStyle(
                                  fontSize: widget.isCompact ? 11 : 12,
                                  fontWeight: FontWeight.w600,
                                  color: const Color(0xFF1A1A1A),
                                ),
                              ),
                              const SizedBox(width: 4),
                              Text(
                                '(${(widget.shoe.rating * 100).toInt()})',
                                style: TextStyle(
                                  fontSize: widget.isCompact ? 10 : 11,
                                  color: Colors.grey[500],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      // Price Section
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (widget.shoe.originalPrice != null) ...[
                            Text(
                              'Rp ${_formatPrice(widget.shoe.originalPrice!)}',
                              style: TextStyle(
                                fontSize: widget.isCompact ? 10 : 11,
                                color: Colors.grey[500],
                                decoration: TextDecoration.lineThrough,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 2),
                          ],
                          Text(
                            'Rp ${_formatPrice(widget.shoe.price)}',
                            style: TextStyle(
                              fontSize: widget.isCompact ? 13 : 15,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xFF6366F1),
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _formatPrice(int price) {
    return price.toString().replaceAllMapped(
          RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
          (Match m) => '${m[1]}.',
        );
  }
}