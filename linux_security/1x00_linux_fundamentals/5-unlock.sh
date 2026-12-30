#!/bin/bash
chattr -i "$1"
rm -rf "$1"
