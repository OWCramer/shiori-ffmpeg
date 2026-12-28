#!/bin/sh
# This Source Code Form is subject to the terms of the Mozilla Public License, v. 2.0.
# If a copy of the MPL was not distributed with this file, You can obtain one at
# https://mozilla.org/MPL/2.0/.
#
# Fetches FFmpeg into Vendor/ffmpeg, pinned. Built LGPL-2.1-or-later (no --enable-gpl, no
# nonfree parts), which Shiori may link. NEKOPARA Vol. 3's opening and ending movies
# are WMV 9 (WMV3, Main profile) with WMA 2 sound in ASF, which iOS's own players don't play.
# Then run Scripts/ffmpeg/build-ios-ffmpeg.sh.
set -eu
cd "$(dirname "$0")/../.."
TAG=n8.0.3
COMMIT=8ae0b34901ba60a802f183ee75a250a9fc3e09a5
mkdir -p Vendor
if [ ! -d Vendor/ffmpeg ]; then
  git -c advice.detachedHead=false clone --quiet --depth 1 --branch "$TAG" https://github.com/FFmpeg/FFmpeg.git Vendor/ffmpeg
fi
if [ "$(git -C Vendor/ffmpeg rev-parse HEAD)" != "$COMMIT" ]; then
  echo "Vendor/ffmpeg is not $TAG at $COMMIT; remove it and run again" >&2
  exit 1
fi
echo "==> Vendor/ffmpeg ($TAG, $COMMIT)"
