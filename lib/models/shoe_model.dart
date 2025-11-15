import 'package:flutter/material.dart';

class ShoeModel {
  final String name;
  final String brand;
  final int price;
  final int? originalPrice;
  final double rating;
  final String image;
  final String? discount;
  final bool isNew;
  final Color bgColor;

  ShoeModel({
    required this.name,
    required this.brand,
    required this.price,
    this.originalPrice,
    required this.rating,
    required this.image,
    this.discount,
    required this.isNew,
    required this.bgColor,
  });

  // Static method untuk mendapatkan list sepatu
  static List<ShoeModel> getShoesList() {
    return [
      ShoeModel(
        name: 'Air Max 2024',
        brand: 'Nike',
        price: 899000,
        originalPrice: 1299000,
        rating: 4.8,
        image: '👟',
        discount: '-30%',
        isNew: false,
        bgColor: const Color(0xFFDCFCE7),
      ),
      ShoeModel(
        name: 'Classic Leather',
        brand: 'Adidas',
        price: 899000,
        originalPrice: null,
        rating: 4.6,
        image: '👟',
        discount: null,
        isNew: true,
        bgColor: const Color(0xFFFEF3C7),
      ),
      ShoeModel(
        name: 'Running Pro',
        brand: 'Puma',
        price: 749000,
        originalPrice: null,
        rating: 4.5,
        image: '👟',
        discount: null,
        isNew: false,
        bgColor: const Color(0xFFDCFCE7),
      ),
      ShoeModel(
        name: 'Street Style',
        brand: 'Vans',
        price: 449000,
        originalPrice: 599000,
        rating: 4.7,
        image: '👟',
        discount: '-25%',
        isNew: false,
        bgColor: const Color(0xFFE0E7FF),
      ),
      ShoeModel(
        name: 'Sport Elite',
        brand: 'Nike',
        price: 1499000,
        originalPrice: null,
        rating: 4.9,
        image: '👟',
        discount: null,
        isNew: true,
        bgColor: const Color(0xFFFEE2E2),
      ),
      ShoeModel(
        name: 'Urban Walk',
        brand: 'Converse',
        price: 549000,
        originalPrice: null,
        rating: 4.4,
        image: '👟',
        discount: null,
        isNew: false,
        bgColor: const Color(0xFFFCE7F3),
      ),
      ShoeModel(
        name: 'Performance X',
        brand: 'Reebok',
        price: 1199000,
        originalPrice: null,
        rating: 4.7,
        image: '👟',
        discount: null,
        isNew: false,
        bgColor: const Color(0xFFE0F2FE),
      ),
      ShoeModel(
        name: 'Comfort Plus',
        brand: 'Skechers',
        price: 599000,
        originalPrice: 799000,
        rating: 4.5,
        image: '👟',
        discount: '-25%',
        isNew: false,
        bgColor: const Color(0xFFFEF3C7),
      ),
    ];
  }
}