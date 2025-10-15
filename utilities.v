module main

import os
import strconv

fn input_u64(prompt string) !u64 {
	str := os.input(prompt)
	return strconv.atou64(str) or { error('Input harus berupa angka positif. Coba lagi.') }
}

fn aksi_konfirmasi(prompt string) bool {
	konfirmasi := os.input(prompt)
	return konfirmasi == 'y' || konfirmasi == 'Y'
}

fn verifikasi_pin() bool {
	mut percobaan := u8(0)

	for percobaan < maksimal_percobaan {
		masukan_pin := os.input('Silakan masukkan PIN Anda: ')

		if masukan_pin.len != pin.len {
			println('Panjang pin tidak sesuai. Silakan coba lagi.')
			percobaan += 1
			continue
		}

		mut valid := true
		for c in masukan_pin {
			if !c.is_digit() {
				valid = false
				break
			}
		}

		if !valid {
			println('Input tidak valid. PIN harus berupa angka.')
			percobaan++
			continue
		}

		if masukan_pin != pin {
			println('PIN salah. Silakan coba lagi.')
			percobaan += 1
		}

		println('PIN berhasil diverifikasi. Selamat datang.')
		return true
	}

	println('Kartu Anda diblokir karena melebihi batas percobaan PIN.')
	println('Silakan hubungi layanan pelanggan.')
	return false
}

fn cek_saldo(status StatusATM) {
	println('Saldo rekening Anda: Rp${status.saldo}')
}

fn tarik_tunai(mut status StatusATM) {
	sisa_batas := if status.total_penarikan_hari_ini >= batas_harian {
		0
	} else {
		batas_harian - status.total_penarikan_hari_ini
	}

	if sisa_batas == 0 {
		println('Batas penarikan harian (Rp${batas_harian}) telah tercapai.')
		return
	}

	if status.saldo == 0 {
		println('Saldo tidak cukup untuk penarikan.')
		return
	}

	println('Batas penarikan harian: Rp${batas_harian}')
	println('Kuota tersisa hari ini: Rp${sisa_batas}')

	for {
		penarikan := input_u64('\nMasukkan jumlah penarikan: Rp') or {
			println('Jumlah penarikan tidak valid. Silakan coba lagi.')
			continue
		}

		if penarikan == 0 {
			println('Jumlah minimal penarikan adalah Rp1.')
		}

		if penarikan > status.saldo {
			println('Jumlah melebihi saldo (Rp${status.saldo})')
		}

		if penarikan > sisa_batas {
			println('Jumlah melebihi kuota harian tersisa (Rp${sisa_batas}).')
			continue
		}

		if !aksi_konfirmasi('\nKonfirmasi: Tarik Tunai Rp${penarikan}? (y/t): ') {
			println('Transaksi dibatalkan.')
			break
		}

		status.saldo -= penarikan
		status.total_penarikan_hari_ini += penarikan

		println('Penarikan berhasil.')
		println('Jumlah ditarik         : Rp${penarikan}')
		println('Saldo akhir            : Rp${status.saldo}')
		println('Total ditarik hari ini : Rp${status.total_penarikan_hari_ini}')
		break
	}
}

fn setor_tunai(mut status StatusATM) {
	for {
		setoran := input_u64('\nMasukkan jumlah setoran: Rp') or {
			println('Jumlah setoran tidak valid. Silakan coba lagi.')
			continue
		}

		if setoran == 0 {
			println('Jumlah minimal setoran adalah Rp1.')
			continue
		}

		if !aksi_konfirmasi('\nKonfirmasi: Setor tunai Rp${setoran}? (y/t): ') {
			println('Transaksi dibatalkan.')
			break
		}

		status.saldo += setoran
		println('Setoran berhasil.')
		println('Jumlah disetor: Rp${setoran}')
		println('Saldo akhir: Rp${status.saldo}')
		break
	}
}
