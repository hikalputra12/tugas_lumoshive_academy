#!/bin/bash

echo -e "\n=== Selamat datang di program menghitung harga diskon barang ===\n"

harga_diskon(){
  read -p "Masukkan Nama Produk: " nama_produk
  read -p "Masukkan Harga Produk: " harga_awal
  read -p "masukkan Diskon(%): " diskon

  potongan_harga=$(( ($diskon*$harga_awal) /100 ))
  harga_akhir=$(( $harga_awal-$potongan_harga ))

  echo -e "\n=== Detail Diskon ===\n"

  echo "Nama Produk    : $nama_produk"
  echo "Harga Awal     : $harga_awal"
  echo "Diskon         : $diskon%"
  echo "Potongan Harga : Rp $potongan_harga"
  echo "Harga Akhir    : Rp $harga_akhir"

  echo -e "\n====================\n"

  while true; do
    read -p "Apakah ingin menghitung produk lain? (y/n): " jawaban
    if [ "$jawaban" == "y" ]; then
      harga_diskon
      break
    else 
     echo "Terimakasih telah menggunakan program ini"
     break
    fi
  done
}
harga_diskon


