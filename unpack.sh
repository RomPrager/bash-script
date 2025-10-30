#!/usr/bin/env bash
# shellcheck disable=all

compress_counter=0
verbose=0
recursive=0
not_decompressed=0

while getopts "vr" opt 2>/dev/null; do
    case "$opt" in
        v) verbose=1 ;;
        r) recursive=1 ;;
    esac
done
shift $((OPTIND - 1))

function decompress_file() {
    case ${type} in
        *gzip*)
            (( verbose )) && echo "Unpacking : $current"
            gunzip -c ${current} > "${current%.gz}" && compress_counter=$((compress_counter + 1)) || ((not_decompressed++))
            ;;
        *bzip2*)
            (( verbose )) && echo "Unpacking : $current"
            bunzip2 -c ${current} > "${current%.bz2}" && compress_counter=$((compress_counter + 1)) || ((not_decompressed++))
            ;;
        *Zip*)
            (( verbose )) && echo "Unpacking : $current"
             unzip -q -o ${current} -d $(dirname ${current}) && compress_counter=$((compress_counter + 1)) || ((not_decompressed++))
	
            ;;
        *compress*)
            (( verbose )) && echo echo "Unpacking : $current"
            uncompress -c ${current} > "${current%.Z}" && compress_counter=$((compress_counter + 1)) || ((not_decompressed++))
            ;;
        *)
            (( verbose )) && echo "Ignoring $(basename "$current")"
            ((not_decompressed++))
            ;;

    esac
}

function process_directory() {
    local dir="$1"
    
    if (( recursive )); then
        while IFS= read -r file; do
            [ -f "$file" ] || continue
            current="$file"
            type=$(file -b "$current")
            decompress_file "$current" "$type"
        done < <(find "$dir" -type f)
    else
        for file in "$dir"/*; do
            [ -f "$file" ] || continue
            current="$file"
            type=$(file -b "$current")
            decompress_file "$current" "$type"
        done
    fi
}

while (( $# != 0 )); do
    current=${1}
    if [ ! -e ${current} ]; then
        ((not_decompressed++))
    
    elif [ -d ${current} ]; then
        process_directory $current
    
    elif [ -f ${current} ]; then
        type=$(file -b ${current})
        decompress_file
    fi    
    shift
done

echo "Decompressed ${compress_counter} archive(s)"
exit ${not_decompressed}
