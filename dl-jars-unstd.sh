awk -v RS='}' '
{
    name = ""
    url = ""

    if (match($0, /"name"[[:space:]]*:[[:space:]]*"[^"]+"/)) {
        s = substr($0, RSTART, RLENGTH)
        sub(/^"name"[[:space:]]*:[[:space:]]*"/, "", s)
        sub(/"$/, "", s)
        name = s
    }

    if (match($0, /"url"[[:space:]]*:[[:space:]]*"[^"]+"/)) {
        s = substr($0, RSTART, RLENGTH)
        sub(/^"url"[[:space:]]*:[[:space:]]*"/, "", s)
        sub(/"$/, "", s)
        sub(/\/+$/, "", s)
        url = s
    }

    if (name != "" && url != "") {
        n = split(name, parts, ":")
        gsub(/\./, "/", parts[1])
        res = url "/" parts[1] "/" parts[2] "/" parts[3] "/" parts[2] "-" parts[3]
        if (n > 3 && parts[4] != "") {
            res = res "-" parts[4]
        }
        print res ".jar"
    }
}' "$1" | sed 's/^/wget /g'