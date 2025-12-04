TARGET_DIR="${1:-.}"

echo "Очищення директорії: $TARGET_DIR"

find "$TARGET_DIR" -type f -empty -print -delete
find "$TARGET_DIR" -type d -empty -print -delete

