import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:ticket_app/home_page.dart';

class PaymentProofPage extends StatefulWidget {
    final String title;
    final String type;
    final int price;

    const PaymentProofPage({
        super.key,
        required this.title,
        required this.type,
        required this.price,
    });

    @override
    State<PaymentProofPage> createState() => _PaymentProofPageState();
}

class _PaymentProofPageState extends State<PaymentProofPage> {
    bool _isDownloaded = false;

    @override

    Widget build(BuildContext context) {
        return Scaffold(
            backgroundColor: Colors.grey[200],
            appBar: AppBar(
                automaticallyImplyLeading: false, // supaya tanda panah back hilang
                title: Text(
                    "Bukti Pembayaran",
                    style: GoogleFonts.poppins(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                    ),
                ),
                centerTitle: true,
            ),
            body: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 60),
                child: Column(
                    children: [
                        if (_isDownloaded)
                            Container(
                                height: 45,
                                width: double.infinity,
                                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                                decoration: BoxDecoration(
                                    color: const Color(0xFFF0FFF4),
                                    border: Border.all(
                                        color: const Color(0xFFA0F0BC),
                                        width: 2,
                                    ),
                                    borderRadius: BorderRadius.circular(10),
                                ),
                                child: Row(
                                    children: [
                                        const Icon(
                                            Icons.check_circle_outline,
                                            color: Color(0xFF008746),
                                            size: 20,
                                        ),
                                        const SizedBox(width: 8),
                                        Text(
                                            "Bukti pembayaran berhasil diunduh!",
                                            style: GoogleFonts.poppins(
                                                fontSize: 15,
                                                fontWeight: FontWeight.w400,
                                                color: const Color(0xFF008746),
                                            ),
                                        ),
                                    ],
                                ),
                            ),
                        const SizedBox(height: 24),
                        Container(
                            height: 490,
                            width: double.infinity,
                            decoration: BoxDecoration(
                                color: Colors.white,
                                border: Border.all(
                                    color: const Color(0xFFE5E7EB),
                                ),
                                borderRadius: BorderRadius.circular(16)
                            ),
                            child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 32),
                                child: Column(
                                    children: [
                                        Container(
                                            padding: const EdgeInsets.all(4),
                                            decoration: const BoxDecoration(
                                                shape: BoxShape.circle,
                                                color: Color(0x331D4ED8),
                                            ),
                                            child: const Icon(
                                                Icons.check_rounded,
                                                size: 60,
                                                color: Color(0xFF2563EB),
                                            )
                                        ),
                                        const SizedBox(height: 16),
                                        Text(
                                            "Pembayaran Berhasil",
                                            style: GoogleFonts.poppins(
                                                fontSize: 20,
                                                fontWeight: FontWeight.bold,
                                            ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                            "Transaksi kamu telah selesai.",
                                            style: GoogleFonts.poppins(
                                                fontSize: 14,
                                                fontWeight: FontWeight.w400,
                                                color: const Color(0xFF6B7280),
                                            ),
                                        ),
                                        Text(
                                            "Detail pembelian ada di bawah ini.",
                                            style: GoogleFonts.poppins(
                                                fontSize: 14,
                                                fontWeight: FontWeight.w400,
                                                color: const Color(0xFF6B7280),
                                            ),
                                        ),
                                        const SizedBox(height: 24),
                                        Container(
                                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                                            decoration: BoxDecoration(
                                                color: const Color(0xFFF8FAFC),
                                                // border: Border.all(color: const Color(0xFFE5E7EB)),
                                                borderRadius: BorderRadius.circular(12),
                                            ),
                                            child: Column(
                                                children: [
                                                    Row(
                                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                        children: [
                                                            Column(
                                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                                mainAxisAlignment: MainAxisAlignment.center,
                                                                children: [
                                                                    Text(
                                                                        widget.title,
                                                                        style: GoogleFonts.poppins(
                                                                            fontSize: 16,
                                                                            fontWeight: FontWeight.w500,
                                                                        ),
                                                                    ),
                                                                    Text(
                                                                        widget.type,
                                                                        style: GoogleFonts.poppins(
                                                                            fontSize: 14,
                                                                            fontWeight: FontWeight.w400,
                                                                            color: const Color(0xFF9CA3AF),
                                                                        ),
                                                                    ),
                                                                ],
                                                            ),
                                                            Text(
                                                                "Rp${NumberFormat("#,###", "id_ID").format(widget.price)}",
                                                                style: GoogleFonts.poppins(
                                                                    fontSize: 16,
                                                                    fontWeight: FontWeight.w600,
                                                                ),
                                                            ),
                                                        ],
                                                    ),
                                                    const SizedBox(height: 16), // jarak antar baris
                                                    Container(
                                                        decoration: const BoxDecoration(
                                                            border: Border(
                                                                bottom: BorderSide(
                                                                    color: Color(0xFFE5E7EB),
                                                                    width: 2
                                                                ),
                                                            ),
                                                        ),
                                                        child: Padding(
                                                            padding: const EdgeInsets.only(bottom: 8),
                                                            child: Row(
                                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                children: [
                                                                    Text(
                                                                        "Total Pembayaran",
                                                                        style: GoogleFonts.poppins(
                                                                            fontSize: 18,
                                                                            fontWeight: FontWeight.bold,
                                                                        ),
                                                                    ),
                                                                    Text(
                                                                        "Rp${NumberFormat("#,###", "id_ID").format(widget.price)}",
                                                                        style: GoogleFonts.poppins(
                                                                            fontSize: 18,
                                                                            fontWeight: FontWeight.bold,
                                                                            color: const Color(0xFF1D4ED8),
                                                                        ),
                                                                    ),
                                                                ],
                                                            ),
                                                        ),
                                                    ),
                                                ],
                                            ),
                                        ),
                                        const Spacer(),
                                        Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                                ElevatedButton(
                                                    style: ElevatedButton.styleFrom(
                                                        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                                                        backgroundColor: Colors.white,
                                                        foregroundColor: const Color(0xFF2563EB), // warna teks/icon
                                                        shape: RoundedRectangleBorder(
                                                            borderRadius: BorderRadius.circular(12),
                                                            side: const BorderSide(
                                                                color: Color(0xFF2563EB),
                                                                width: 2,
                                                            )
                                                        )
                                                    ),
                                                    onPressed: () {
                                                        Navigator.push(
                                                            context,
                                                            MaterialPageRoute(builder: (context) => const HomePage()),
                                                        );
                                                    },
                                                    child: Text(
                                                        "Kembali",
                                                        style: GoogleFonts.poppins(
                                                            fontSize: 16,
                                                            fontWeight: FontWeight.w600,
                                                        ),
                                                    ),
                                                ),
                                                ElevatedButton(
                                                    style: ElevatedButton.styleFrom(
                                                        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 12),
                                                        backgroundColor: const Color(0xFF2563EB),
                                                        foregroundColor: Colors.white, // warna teks/icon
                                                        shape: RoundedRectangleBorder(
                                                            borderRadius: BorderRadius.circular(12),
                                                            side: const BorderSide(
                                                                color: Color(0xFF2563EB),
                                                                width: 2,
                                                            )
                                                        )
                                                    ),
                                                    onPressed: () {
                                                        setState(() {
                                                            _isDownloaded = true;
                                                        });

                                                        // alert otomatis hilang setelah 5 detik
                                                        Future.delayed(const Duration(seconds: 5), () {
                                                            setState(() {
                                                              _isDownloaded = false;
                                                            });
                                                        });
                                                    },
                                                    child: Text(
                                                        "Unduh bukti",
                                                        style: GoogleFonts.poppins(
                                                            fontSize: 16,
                                                            fontWeight: FontWeight.w600,
                                                        ),
                                                    ),
                                                ),
                                            ],
                                        ),
                                    ],
                                ),
                            ),
                        )
                    ],
                ),
            ),
        );
    }
}