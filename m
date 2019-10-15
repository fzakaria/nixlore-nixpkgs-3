From: "LouisDK1" <LouisDK1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] MythTV 29.1 -> 30.0
Date: Tue, 15 Oct 2019 21:07:03 +0000
Message-ID: <71002.c542405161@nixpkgs.nixlore.dev>
In-Reply-To: <71002@nixpkgs.nixlore.dev>
References: <71002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71002#issuecomment-542405161
X-GitHub-Login: LouisDK1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_building '/nix/store/z7p5knmsrif1l9zf1m46h91ng3zpjnnn-mythtv-30.0.drv'...
unpacking sources
unpacking source archive /nix/store/fkm3d0yvrd4cq5y0aam4lsm32j6hqf2z-source
source root is source/mythtv
patching sources
applying patch /nix/store/2hsa4z1kqsk53lcg405pj2hq47yxlkrn-004-exiv2.patch
patching file libs/libmythmetadata/imagemetadata.cpp
applying patch /nix/store/m6jzly65il7xkpdkh0h522y2p7fwj9gf-disable_xnvctrl_detection.patch
patching file configure
Hunk #1 FAILED at 6641.
1 out of 1 hunk FAILED -- saving rejects to file configure.rej
builder for '/nix/store/z7p5knmsrif1l9zf1m46h91ng3zpjnnn-mythtv-30.0.drv' failed with exit code 1_

I'm a bit unsure if I have disabled enough stuff in disable_xnvctrl_detection.patch - is enough to comment line from line 6644 (if enabled xnvctrl; then) or should I start at line 6640 (if enabled x11; then) ?
