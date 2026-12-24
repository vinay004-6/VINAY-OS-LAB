set -u

mkdir -p backup || exit 1

count=0

for file in *.txt
do
    [ -f "$file" ] || continue

    if [ -e "backup/$file" ]; then
        printf 'Skipped: %s (exists)\n' "$file"

    elif cp -- "$file" backup/; then
        printf 'Copied: %s\n' "$file"
        count=$((count + 1))

    else
        printf 'Copy failed: %s\n' "$file" >&2
        exit 1
    fi
done

printf 'Files copied: %d\n' "$count"