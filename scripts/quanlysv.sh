
#!/bin/bash

# Xac dinh duong dan file du lieu
BASE_DIR="$(cd "$(dirname "$0")/.." && pwd)"
FILE="$BASE_DIR/data/sinhvien.txt"

# Kiem tra file du lieu
if [ ! -f "$FILE" ]; then
    echo "Khong tim thay file sinhvien.txt"
    exit 1
fi

# Ham hien thi danh sach sinh vien
hien_thi() {
    echo "===== DANH SACH SINH VIEN ====="
    printf "%-10s %-20s %s\n" "Ma SV" "Ho ten" "Diem"
    awk -F',' '{
        printf "%-10s %-20s %s\n", $1, $2, $3
    }' "$FILE"
}

# Ham tim kiem sinh vien
tim_kiem() {
    read -p "Nhap ma sinh vien can tim: " ma

    ketqua=$(grep -i "^${ma}," "$FILE")

    if [ -n "$ketqua" ]; then
        echo "Thong tin sinh vien:"
        echo "$ketqua"
    else
        echo "Khong tim thay sinh vien!"
    fi
}

# Ham thong ke sinh vien dat va khong dat
thong_ke() {
    awk -F',' '
    {
        if ($3 >= 5)
            dat++
        else
            khongdat++
    }
    END {
        print "So sinh vien dat:", dat
        print "So sinh vien khong dat:", khongdat
        print "Tong so sinh vien:", dat + khongdat
    }' "$FILE"
}

# Ham tinh diem trung binh
tinh_trung_binh() {
    awk -F',' '
    {
        tong += $3
        dem++
    }
    END {
        if (dem > 0)
            printf "Diem trung binh: %.2f\n", tong / dem
    }' "$FILE"
}

# Ham tim sinh vien co diem cao nhat
diem_cao_nhat() {
    awk -F',' '
    NR == 1 || $3 > max {
        max = $3
    }
    END {
        print "Sinh vien co diem cao nhat:"
        while ((getline dong < ARGV[1]) > 0) {
            split(dong, a, ",")
            if (a[3] == max)
                print dong
        }
    }' "$FILE"
}

# Ham sap xep diem giam dan
sap_xep() {
    echo "===== SINH VIEN THEO DIEM GIAM DAN ====="
    sort -t',' -k3,3nr "$FILE"
}

# Chuong trinh chinh
while true
do
    echo
    echo "===== CHUONG TRINH QUAN LY SINH VIEN ====="
    echo "1. Hien thi danh sach sinh vien"
    echo "2. Tim kiem sinh vien theo ma"
    echo "3. Thong ke sinh vien dat va khong dat"
    echo "4. Tinh diem trung binh"
    echo "5. Hien thi sinh vien co diem cao nhat"
    echo "6. Sap xep sinh vien theo diem giam dan"
    echo "0. Thoat chuong trinh"

    read -p "Nhap lua chon: " chon

    case $chon in
        1)
            hien_thi
            ;;
        2)
            tim_kiem
            ;;
        3)
            thong_ke
            ;;
        4)
            tinh_trung_binh
            ;;
        5)
            diem_cao_nhat
            ;;
        6)
            sap_xep
            ;;
        0)
            echo "Cam on ban da su dung chuong trinh!"
            break
            ;;
        *)
            echo "Lua chon khong hop le! Vui long nhap lai."
            ;;
    esac
done
