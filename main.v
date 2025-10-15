import os

fn main() {
	if !verifikasi_pin() {
		return
	}

	mut status := StatusATM{
		saldo:                    saldo_awal
		total_penarikan_hari_ini: 0
	}

	for {
		println('\n=== Mesin ATM Sederhana ===')
		println('1. Cek Saldo')
		println('2. Tarik Tunai')
		println('3. Setor Tunai')
		println('4. Keluar')

		pilihan := os.input('Pilih menu: ')
		if pilihan.len != 1 {
			println('Pilihan tidak valid. Harap pilih angka 1-4.')
			continue
		}

		match pilihan[0] {
			`1` {
				cek_saldo(status)
			}
			`2` {
				tarik_tunai(mut status)
			}
			`3` {
				setor_tunai(mut status)
			}
			`4` {
				println('Terima kasih telah menggunakan layanan kami.')
				return
			}
			else {
				println('Pilihan tidak valid. Harap pilih angka 1-4.')
			}
		}
	}
}
