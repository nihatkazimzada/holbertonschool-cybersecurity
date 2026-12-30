#!/bin/bash
ls -l "$1" 2>/dev/null | awk 'NR>1 {print $3}' | sort | uniq -c | sort -nr | head -n 1 | awk '{print $1, $2}'
