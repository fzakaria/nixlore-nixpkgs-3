From: "l2dy" <l2dy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ffmpeg > 3.1 is broken on darwin
Date: Wed, 31 Aug 2016 00:53:24 +0000
Message-ID: <18137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18137
X-GitHub-Login: l2dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

From https://hydra.nixos.org/job/nixpkgs/trunk/ffmpeg_3_1.x86_64-darwin:
Build 39208806 and 39410737 are both for ffmpeg-3.1.2 and the later failed with `libavcodec/audiotoolboxdec.c:71:16: error: use of undeclared identifier 'kAudioFormatEnhancedAC3'; did you mean 'kAudioFormat60958AC3'?`.
## Technical details
- System: Mac OS X

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18137
