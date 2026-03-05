import 'package:flutter/material.dart';

class PaymentDataScreen extends StatefulWidget {
  const PaymentDataScreen({super.key});

  @override
  State<PaymentDataScreen> createState() => _PaymentDataScreenState();
}

class _PaymentDataScreenState extends State<PaymentDataScreen> {
  int _selectedMethod = 1;
  bool _saveCard = true;

  final _cardHolderController = TextEditingController();
  final _cardNumberController = TextEditingController();
  final _expiryController = TextEditingController();
  final _cvvController = TextEditingController();

  final List<String> _methods = ['PayPal', 'Credit', 'Wallet'];

  @override
  void dispose() {
    _cardHolderController.dispose();
    _cardNumberController.dispose();
    _expiryController.dispose();
    _cvvController.dispose();
    super.dispose();
  }

  Widget _buildInputCard({required Widget child}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEFF1F8),
      appBar: AppBar(
        backgroundColor: const Color(0xFFEFF1F8),
        elevation: 0,
        leading: const BackButton(color: Colors.black),
        title: const Text(
          'Payment data',
          style: TextStyle(
              color: Colors.black,
              fontSize: 17,
              fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // ── Total price ──────────────────────────────────────
            const Text('Total price',
                style: TextStyle(color: Color(0xFFAAAAAA), fontSize: 14)),
            const SizedBox(height: 4),
            const Text(
              '\$2,280.00',
              style: TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
                color: Color(0xFF5B6EF7),
              ),
            ),
            const SizedBox(height: 24),

            // ── Payment Method ───────────────────────────────────
            const Text('Payment Method',
                style: TextStyle(color: Color(0xFFAAAAAA), fontSize: 13)),
            const SizedBox(height: 10),
            Row(
              children: List.generate(_methods.length, (i) {
                final selected = _selectedMethod == i;
                return Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _selectedMethod = i),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      margin: EdgeInsets.only(right: i < 2 ? 10 : 0),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      decoration: BoxDecoration(
                        color: selected
                            ? const Color(0xFF5B6EF7)
                            : Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.06),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            _methods[i],
                            style: TextStyle(
                              color: selected
                                  ? Colors.white
                                  : const Color(0xFF999999),
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                          ),
                          if (selected) ...[
                            const SizedBox(width: 6),
                            Container(
                              width: 20,
                              height: 20,
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.35),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(Icons.check,
                                  color: Colors.white, size: 13),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                );
              }),
            ),
            const SizedBox(height: 24),

            // ── Card number ──────────────────────────────────────
            const Text('Card number',
                style: TextStyle(color: Color(0xFFAAAAAA), fontSize: 13)),
            const SizedBox(height: 8),
            _buildInputCard(
              child: Row(
                children: [
                  const SizedBox(width: 14),
                  // Mastercard con SizedBox de tamaño fijo
                  SizedBox(
                    width: 46,
                    height: 56,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Positioned(
                          left: 0,
                          child: Container(
                            width: 28,
                            height: 28,
                            decoration: const BoxDecoration(
                              color: Color(0xFFEB001B),
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                        Positioned(
                          left: 16,
                          child: Container(
                            width: 28,
                            height: 28,
                            decoration: BoxDecoration(
                              color: const Color(0xFFF79E1B).withOpacity(0.9),
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      controller: _cardNumberController,
                      keyboardType: TextInputType.number,
                      maxLength: 19,
                      style: const TextStyle(
                          color: Color(0xFFBBBBBB),
                          fontSize: 15,
                          letterSpacing: 3),
                      decoration: const InputDecoration(
                        counterText: '',
                        hintText: '**** **** **** ****',
                        hintStyle: TextStyle(
                            color: Color(0xFFCCCCCC), letterSpacing: 3),
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        contentPadding:
                            EdgeInsets.symmetric(vertical: 16),
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                ],
              ),
            ),
            const SizedBox(height: 14),

            // ── Valid until + CVV ────────────────────────────────
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Valid until',
                          style: TextStyle(
                              color: Color(0xFFAAAAAA), fontSize: 13)),
                      const SizedBox(height: 8),
                      _buildInputCard(
                        child: TextField(
                          controller: _expiryController,
                          keyboardType: TextInputType.datetime,
                          style: const TextStyle(
                              color: Colors.black87, fontSize: 14),
                          decoration: const InputDecoration(
                            border: InputBorder.none,
                            enabledBorder: InputBorder.none,
                            focusedBorder: InputBorder.none,
                            hintText: 'Month / Year',
                            hintStyle: TextStyle(
                                color: Color(0xFFCCCCCC), fontSize: 13),
                            contentPadding: EdgeInsets.symmetric(
                                horizontal: 16, vertical: 16),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('CVV',
                          style: TextStyle(
                              color: Color(0xFFAAAAAA), fontSize: 13)),
                      const SizedBox(height: 8),
                      _buildInputCard(
                        child: TextField(
                          controller: _cvvController,
                          obscureText: true,
                          maxLength: 3,
                          keyboardType: TextInputType.number,
                          style: const TextStyle(
                              color: Colors.black87, fontSize: 14),
                          decoration: const InputDecoration(
                            border: InputBorder.none,
                            enabledBorder: InputBorder.none,
                            focusedBorder: InputBorder.none,
                            hintText: '***',
                            counterText: '',
                            hintStyle: TextStyle(
                                color: Color(0xFFCCCCCC), fontSize: 13),
                            contentPadding: EdgeInsets.symmetric(
                                horizontal: 16, vertical: 16),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),

            // ── Card holder ──────────────────────────────────────
            const Text('Card holder',
                style: TextStyle(color: Color(0xFFAAAAAA), fontSize: 13)),
            const SizedBox(height: 8),
            _buildInputCard(
              child: TextField(
                controller: _cardHolderController,
                textCapitalization: TextCapitalization.words,
                style: const TextStyle(color: Colors.black87, fontSize: 14),
                decoration: const InputDecoration(
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  hintText: 'Your name and surname',
                  hintStyle:
                      TextStyle(color: Color(0xFFCCCCCC), fontSize: 13),
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                ),
              ),
            ),
            const SizedBox(height: 22),

            // ── Save card switch ─────────────────────────────────
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Save card data for future payments',
                  style:
                      TextStyle(color: Color(0xFF888888), fontSize: 13),
                ),
                Transform.scale(
                  scale: 0.85,
                  child: Switch(
                    value: _saveCard,
                    onChanged: (v) => setState(() => _saveCard = v),
                    activeColor: Colors.white,
                    activeTrackColor: const Color(0xFF5B6EF7),
                    inactiveThumbColor: Colors.white,
                    inactiveTrackColor: Colors.grey.shade300,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 28),

            // ── Proceed to confirm ───────────────────────────────
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF5B6EF7),
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                onPressed: () {
                  if (_cardHolderController.text.trim().isEmpty ||
                      _cardNumberController.text.trim().isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Please fill in all fields'),
                        backgroundColor: Color(0xFF5B6EF7),
                      ),
                    );
                    return;
                  }
                  final cardNum =
                      _cardNumberController.text.replaceAll(' ', '');
                  Navigator.pop(context, {
                    'cardHolder': _cardHolderController.text.trim(),
                    'cardLastFour': cardNum.length >= 4
                        ? cardNum.substring(cardNum.length - 4)
                        : '****',
                    'paymentMethod': _methods[_selectedMethod],
                  });
                },
                child: const Text(
                  'Proceed to confirm',
                  style: TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
