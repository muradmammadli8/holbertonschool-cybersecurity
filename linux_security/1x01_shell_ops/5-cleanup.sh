#!/bin/bash

while IFS= read -r username || [[ -n "$username" ]]; do
    if [[ -z "$username" ]]; then
        continue
    fi

    if id "$username" >/dev/null 2>&1; then
        if passwd -l "$username" >/dev/null 2>&1; then
            echo "User $username locked"
        fi
    else
        echo "User $username not found"
    fi
done < "$1"
