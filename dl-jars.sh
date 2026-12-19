grep -oE 'https://[^"]+' "$1" | grep -vE "linux|osx|client" | grep '.jar' | sed 's/^/wget /g'
