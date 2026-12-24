#!/bin/bash
if [ -f "/opt/frankenphp/frankenphp/binary/frankenphp-version.txt" ] \
; then \
frankenphp_version="$(< /opt/frankenphp/frankenphp/binary/frankenphp-version.txt)" \
&& lscpu_arch=$(lscpu | grep Architecture | awk '{print $2}') \
&& if \
[[ $lscpu_arch = "aarch64" ]] \
; then \
frankenphp_cpu_arch="aarch64" \
; fi \
&& if \
[[ $lscpu_arch = "x86_64" ]] \
; then \
frankenphp_cpu_arch="x86_64" \
; fi \
&& rm -f \
/opt/frankenphp/frankenphp/binary/frankenphp-new \
&& curl -Lo \
/opt/frankenphp/frankenphp/binary/frankenphp-new \
https://github.com/php/frankenphp/releases/download/v"$frankenphp_version"/frankenphp-linux-"$frankenphp_cpu_arch" \
&& if sudo /opt/frankenphp/frankenphp/binary/frankenphp-new --version \
; then \
mv \
/opt/frankenphp/frankenphp/binary/frankenphp-new \
/opt/frankenphp/frankenphp/binary/frankenphp \
&& chown \
root:sudo \
/opt/frankenphp/frankenphp/binary/frankenphp \
&& chmod -R \
755 \
/opt/frankenphp/frankenphp/binary/frankenphp \
; else \
rm -f \
/opt/frankenphp/frankenphp/binary/frankenphp-new \
&& exit 1 \
; fi \
; fi
