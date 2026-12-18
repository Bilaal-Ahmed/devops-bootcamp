#!/bin/bash
set -Eeuo pipefail
umask 077

if [[ $# -ne 2 || -z ${1-} || -z ${2-} ]]; then
    printf 'Usage: backup-verified.sh SOURCE DEST\n' >&2
    exit 2
fi

if [[ ! -d "$1" || ! -d "$2" ]]; then
    printf 'Both paths must be existing directories.\n' >&2
    exit 2
fi

source_dir=$(realpath -e -- "$1")
dest_dir=$(realpath -e -- "$2")

if [[ "$source_dir" == "$dest_dir" ]]; then
    printf 'Source and destination cannot be the same.\n' >&2
    exit 2
fi

if [[ "$dest_dir" == "$source_dir/"* ]]; then
    printf 'Destination cannot be inside the source.\n' >&2
    exit 2
fi

pending=$(mktemp "$dest_dir/backup.XXXXXX.partial")
restore_dir=$(mktemp -d)

cleanup() {
    [[ -z ${pending:-} ]] || rm -f -- "$pending"
    [[ -z ${restore_dir:-} ]] || rm -rf -- "$restore_dir"
}
trap cleanup EXIT

archive="${pending%.partial}.tar.gz"

if ! tar -czf "$pending" -C "$source_dir" .; then
    printf 'Archive creation failed.\n' >&2
    exit 1
fi

if ! tar -xzf "$pending" -C "$restore_dir" --no-same-owner; then
    printf 'Restore failed.\n' >&2
    exit 1
fi

if ! diff -r -- "$source_dir" "$restore_dir" >&2; then
    printf 'Restore comparison failed.\n' >&2
    exit 1
fi

mv -- "$pending" "$archive"
pending=

printf 'Backup verified successfully.\n'
printf 'Archive: %s\n' "$archive"
