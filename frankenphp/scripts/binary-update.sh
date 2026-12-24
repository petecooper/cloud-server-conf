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
&& sudo rm -f \
/opt/frankenphp/frankenphp/binary/frankenphp-new \
&& sudo curl -Lo \
/opt/frankenphp/frankenphp/binary/frankenphp-new \
https://github.com/php/frankenphp/releases/download/v"$frankenphp_version"/frankenphp-linux-"$frankenphp_cpu_arch" \
&& sudo chown \
root:sudo \
/opt/frankenphp/frankenphp/binary/frankenphp-new \
&& sudo chmod -R \
755 \
/opt/frankenphp/frankenphp/binary/frankenphp-new \
&& sudo ls -al \
/opt/frankenphp/frankenphp/binary/frankenphp-new \
&& if sudo /opt/frankenphp/frankenphp/binary/frankenphp-new --version > /dev/null 2>&1 \
; then \
sudo mv \
/opt/frankenphp/frankenphp/binary/frankenphp-new \
/opt/frankenphp/frankenphp/binary/frankenphp \
&& sudo chown \
root:sudo \
/opt/frankenphp/frankenphp/binary/frankenphp \
&& sudo chmod -R \
755 \
/opt/frankenphp/frankenphp/binary/frankenphp \
&& sudo tree \
-aghpu \
--dirsfirst \
--du \
/opt/frankenphp/frankenphp/binary/ \
&& sudo \
/opt/frankenphp/frankenphp/binary/frankenphp \
--version \
; else \
exit 1 \
; fi \
; fi
