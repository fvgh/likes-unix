#!/bin/bash
# SPDX-License-Identifier: 0BSD
set -eo pipefail
shopt -s nullglob

pushd "$(dirname "${BASH_SOURCE[0]}")" > /dev/null
while IFS='' read -r -d '' filename; do
	SOURCE=$filename
	INSTALLED="/etc/apparmor.d/${filename:2}"
	[ -f "$INSTALLED" ] && cp "$INSTALLED" "$SOURCE"
done < <(find . -type f -print0)
