From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pillow: 6.2.1 -> 7.1.2
Date: Sun, 03 May 2020 20:14:18 +0000
Message-ID: <77714.c623173966@nixpkgs.nixlore.dev>
In-Reply-To: <77714@nixpkgs.nixlore.dev>
References: <77714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77714#issuecomment-623173966
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer ahhh it looks like autopull hasn't been working and my fork's master is 6 days behind.  That makes sense.

In addition, I had some issues with duplicate local master branches...

However, it seems I'm still getting the same issues:
```
python3.7-Pillow> --------------------------------------------------------------------
python3.7-Pillow> PIL SETUP SUMMARY
python3.7-Pillow> --------------------------------------------------------------------
python3.7-Pillow> version      Pillow 7.1.2
python3.7-Pillow> platform     linux 3.7.7 (default, Mar 10 2020, 06:34:06)
python3.7-Pillow> [GCC 9.3.0]
python3.7-Pillow> --------------------------------------------------------------------
python3.7-Pillow> --- JPEG support available
python3.7-Pillow> *** OPENJPEG (JPEG2000) support not available
python3.7-Pillow> --- ZLIB (PNG/ZIP) support available
python3.7-Pillow> *** LIBIMAGEQUANT support not available
python3.7-Pillow> --- LIBTIFF support available
python3.7-Pillow> --- FREETYPE2 support available
python3.7-Pillow> --- LITTLECMS2 support available
python3.7-Pillow> --- WEBP support available
python3.7-Pillow> --- WEBPMUX support available
python3.7-Pillow> *** XCB (X protocol) support not available
python3.7-Pillow> --------------------------------------------------------------------
python3.7-Pillow> To add a missing option, make sure you have the required
python3.7-Pillow> library and headers.
python3.7-Pillow> See https://pillow.readthedocs.io/en/latest/installation.html#building-from-source
python3.7-Pillow> To check the build, run the selftest.py script.
python3.7-Pillow> STREAM b'IHDR' 16 13
python3.7-Pillow> STREAM b'IDAT' 41 213377
python3.7-Pillow> STREAM b'IHDR' 16 13
python3.7-Pillow> STREAM b'tEXt' 41 25
python3.7-Pillow> STREAM b'IDAT' 78 30682
python3.7-Pillow> error: [Errno 2] No such file or directory: 'images/crash_1.tif'
builder for '/nix/store/lisajl85s6gw36gc74lxzgvlqmwmdi82-python3.7-Pillow-7.1.2.drv' failed with exit code 1; last 10 log lines:
  See https://pillow.readthedocs.io/en/latest/installation.html#building-from-source

  To check the build, run the selftest.py script.

  STREAM b'IHDR' 16 13
  STREAM b'IDAT' 41 213377
  STREAM b'IHDR' 16 13
  STREAM b'tEXt' 41 25
  STREAM b'IDAT' 78 30682
  error: [Errno 2] No such file or directory: 'images/crash_1.tif'
[0 built (1 failed)]
error: build of '/nix/store/lisajl85s6gw36gc74lxzgvlqmwmdi82-python3.7-Pillow-7.1.2.drv' failed
```
