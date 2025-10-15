module main

struct StatusATM {
mut:
	saldo                    u64
	total_penarikan_hari_ini u64
}

const pin = '001100'
const batas_harian = u64(50_000_000)
const saldo_awal = u64(1_000_000_000)
const maksimal_percobaan = u8(3)
