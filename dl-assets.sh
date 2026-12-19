grep -oE '"hash": "[^"]+' $1 |
sed 's/"hash": "//g' | sort -u |
sed -E 's%^((..).*)%mkdir -p \2 \&\& wget -P \2 https://resources.download.minecraft.net/\2/\1 || echo \1 >> errnos.txt%g'