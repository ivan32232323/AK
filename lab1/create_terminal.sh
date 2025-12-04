TARGET_DIR="${1:-.}"

gnome-terminal -- bash -c "
  echo 'Запуск destroy.sh';
  ./destroy.sh \"$TARGET_DIR\"; exec bash";
