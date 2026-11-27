
#!/bin/bash

# Xac dinh thu muc bai lam
BASE_DIR="$(cd "$(dirname "$0")/.." && pwd)"
LOG_FILE="$BASE_DIR/logs/hethong.log"

# Tao thu muc logs neu chua co
mkdir -p "$BASE_DIR/logs"

# Ghi va hien thi ket qua
{
    echo "======================================"
    echo "       KIEM TRA THONG TIN HE THONG"
    echo "======================================"

    echo "1. Ten nguoi dung:"
    whoami

    echo
    echo "2. Ten may tinh:"
    hostname

    echo
    echo "3. Ngay gio hien tai:"
    date

    echo
    echo "4. Phien ban Linux Kernel:"
    uname -r

    echo
    echo "5. Dung luong RAM:"
    free -h

    echo
    echo "6. Dung luong o dia:"
    df -h

    echo
    echo "7. Kiem tra ket noi mang:"
    if ping -c 2 -W 3 google.com.vn > /dev/null 2>&1
    then
        echo "Co ket noi mang"
    else
        echo "Khong xac nhan duoc ket noi mang"
    fi

    echo "======================================"
    echo "       KET THUC KIEM TRA"
    echo "======================================"

} 2>&1 | tee "$LOG_FILE"
