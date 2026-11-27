
#!/bin/bash

# Xac dinh thu muc bai lam
BASE_DIR="$(cd "$(dirname "$0")/.." && pwd)"

DATA_DIR="$BASE_DIR/data"
BACKUP_DIR="$BASE_DIR/backup"
LOG_DIR="$BASE_DIR/logs"
LOG_FILE="$LOG_DIR/backup.log"

# Tao thu muc can thiet
mkdir -p "$BACKUP_DIR" "$LOG_DIR"

# Lay thoi gian hien tai
TIME=$(date +"%Y%m%d_%H%M%S")

# Ten file sao luu
BACKUP_FILE="backup_${TIME}.tar.gz"

# Duong dan file sao luu
BACKUP_PATH="$BACKUP_DIR/$BACKUP_FILE"

# Kiem tra thu muc data
if [ ! -d "$DATA_DIR" ]; then
    echo "$(date) | That bai | Khong tim thay thu muc data" >> "$LOG_FILE"
    echo "Khong tim thay thu muc data!"
    exit 1
fi

# Tien hanh sao luu
if tar -czf "$BACKUP_PATH" -C "$BASE_DIR" data; then

    if tar -tzf "$BACKUP_PATH" > /dev/null 2>&1; then
        STATUS="Thanh cong"
        echo "Sao luu thanh cong!"
    else
        STATUS="That bai - File nen khong hop le"
        echo "Sao luu that bai!"
        rm -f "$BACKUP_PATH"
    fi

else
    STATUS="That bai"
    echo "Sao luu that bai!"
    rm -f "$BACKUP_PATH"
fi

# Ghi log
echo "$(date '+%Y-%m-%d %H:%M:%S') | $BACKUP_FILE | $STATUS" >> "$LOG_FILE"

# Hien thi danh sach file da sao luu
echo
echo "===== DANH SACH FILE SAO LUU ====="
ls -lh "$BACKUP_DIR"
echo
echo "Tong so file sao luu:"
find "$BACKUP_DIR" -maxdepth 1 -type f -name "backup_*.tar.gz" | wc -l
