import 'package:flutter/material.dart';
import 'payment_data_screen.dart';
import '../database/database_helper.dart';
import '../models/order.dart';

class PaymentConfirmScreen extends StatefulWidget {
  final String productName;
  final double totalPrice;

  const PaymentConfirmScreen({
    super.key,
    required this.productName,
    required this.totalPrice,
  });

  @override
  State<PaymentConfirmScreen> createState() => _PaymentConfirmScreenState();
}

class _PaymentConfirmScreenState extends State<PaymentConfirmScreen> {
  String _cardHolder = '';
  String _cardLastFour = '';
  String _paymentMethod = 'Credit';
  bool _isLoading = false;
  final _promoController = TextEditingController(text: 'PROMO20-08');

  @override
  void dispose() {
    _promoController.dispose();
    super.dispose();
  }

  Future<void> _processPayment() async {
    setState(() => _isLoading = true);

    final order = Order(
      productName: widget.productName,
      totalPrice: widget.totalPrice,
      paymentMethod: _paymentMethod,
      cardHolder: _cardHolder,
      cardLastFour: _cardLastFour,
      promoCode: _promoController.text.trim(),
      createdAt: DateTime.now().toIso8601String(),
    );

    await DatabaseHelper.instance.insertOrder(order);
    setState(() => _isLoading = false);

    if (!mounted) return;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                color: Color(0xFF5B6EF7),
                shape: BoxShape.circle,
              ),
              child:
                  const Icon(Icons.check, color: Colors.white, size: 36),
            ),
            const SizedBox(height: 16),
            const Text('Payment Successful!',
                style: TextStyle(
                    fontSize: 18, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center),
            const SizedBox(height: 8),
            Text(
              'Your order for "${widget.productName}" has been placed.',
              textAlign: TextAlign.center,
              style:
                  const TextStyle(color: Colors.grey, fontSize: 13),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () =>
                    Navigator.of(context).popUntil((r) => r.isFirst),
                child: const Text('Back to Home'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final hasCard = _cardHolder.isNotEmpty && _cardLastFour.isNotEmpty;

    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FB),
      appBar: AppBar(
        leading: const BackButton(color: Colors.black),
        title: const Text('Payment'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Nike-style promo card ──────────────────────────────
            Container(
              width: double.infinity,
              height: 160,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                gradient: const LinearGradient(
                  colors: [Color(0xFF5B6EF7), Color(0xFF7B8EFF)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Stack(
                children: [
                  // Big "50" watermark
                  Positioned(
                    right: -10,
                    bottom: -20,
                    child: Text(
                      '50',
                      style: TextStyle(
                        fontSize: 130,
                        fontWeight: FontWeight.bold,
                        color: Colors.white.withOpacity(0.15),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Nike swoosh icon
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: const Icon(Icons.sports_handball,
                              color: Color(0xFF5B6EF7), size: 18),
                        ),
                        const SizedBox(height: 12),
                        const Text('\$50 off',
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 28,
                                fontWeight: FontWeight.bold)),
                        const Text('On your first order',
                            style: TextStyle(
                                color: Colors.white70, fontSize: 13)),
                        const SizedBox(height: 6),
                        const Text(
                            '* Promo code valid for orders over \$150.',
                            style: TextStyle(
                                color: Colors.white54, fontSize: 11)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),

            // ── Payment information ────────────────────────────────
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Payment information',
                    style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 15,
                        color: Colors.black)),
                GestureDetector(
                  onTap: () async {
                    // Navega a pantalla 3 (Payment data) y espera resultado
                    final result = await Navigator.push<Map<String, String>>(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const PaymentDataScreen(),
                      ),
                    );
                    if (result != null) {
                      setState(() {
                        _cardHolder = result['cardHolder'] ?? '';
                        _cardLastFour = result['cardLastFour'] ?? '';
                        _paymentMethod = result['paymentMethod'] ?? 'Credit';
                      });
                    }
                  },
                  child: const Text('Edit',
                      style: TextStyle(
                          color: Color(0xFF5B6EF7),
                          fontSize: 14,
                          fontWeight: FontWeight.w600)),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Card info box
            Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  // Mastercard circles
                  SizedBox(
                    width: 42,
                    height: 28,
                    child: Stack(
                      children: [
                        Positioned(
                          left: 0,
                          child: Container(
                            width: 26,
                            height: 26,
                            decoration: const BoxDecoration(
                              color: Colors.red,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                        Positioned(
                          left: 14,
                          child: Container(
                            width: 26,
                            height: 26,
                            decoration: BoxDecoration(
                              color: Colors.orange.withOpacity(0.85),
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        hasCard ? _cardHolder : 'Card holder',
                        style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                            color: Colors.black),
                      ),
                      Text(
                        hasCard
                            ? 'Master Card ending **$_cardLastFour'
                            : 'Master Card ending **98',
                        style: const TextStyle(
                            color: Colors.grey, fontSize: 12),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // ── Promo code ─────────────────────────────────────────
            const Text('Use promo code',
                style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 15,
                    color: Colors.black)),
            const SizedBox(height: 10),
            TextField(
              controller: _promoController,
              style: const TextStyle(
                  color: Color(0xFFAAAAAA), fontSize: 14),
              decoration: const InputDecoration(
                hintText: 'PROMO20-08',
              ),
            ),
            const SizedBox(height: 36),

            // ── Pay button ─────────────────────────────────────────
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _isLoading ? null : _processPayment,
                child: _isLoading
                    ? const SizedBox(
                        height: 22,
                        width: 22,
                        child: CircularProgressIndicator(
                            color: Colors.white, strokeWidth: 2),
                      )
                    : const Text('Pay'),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
