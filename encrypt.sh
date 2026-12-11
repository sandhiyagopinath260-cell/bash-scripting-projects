#!/bin/bash
echo "--- File Encryptor ---"
echo "1. Encrypt File"
echo "2. Decrypt File"
read choice

if [ $choice -eq 1 ]; then
  echo "Enter file name to encrypt:"
  read file
  openssl aes-256-cbc -salt -pbkdf2 -in "$file" -out "$file.enc"
  echo "Encrypted! $file.enc created!"
elif [ $choice -eq 2 ]; then
  echo "Enter .enc file name to decrypt:"
  read file
  echo "Enter output file name:"
  read output
  openssl aes-256-cbc -d -salt -pbkdf2 -in "$file" -out "$output"
  echo "Decrypted! $output created!"
else
  echo "Invalid option!"
fi
