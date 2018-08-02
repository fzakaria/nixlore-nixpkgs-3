From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtorrentRasterbar: 1.1.7 -> 1.1.9
Date: Thu, 02 Aug 2018 06:58:01 +0000
Message-ID: <44335.c409826356@nixpkgs.nixlore.dev>
In-Reply-To: <44335@nixpkgs.nixlore.dev>
References: <44335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44335#issuecomment-409826356
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44335&attempt_id=778b543f-2590-497d-914d-40f04083b2cc)

Attempted: libtorrentRasterbar

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hbsf166rfc05p5p19949q5mw5clc6wv2-libtorrent-rasterbar-1.1.9
shrinking /nix/store/hbsf166rfc05p5p19949q5mw5clc6wv2-libtorrent-rasterbar-1.1.9/lib/libtorrent-rasterbar.so.9.0.0
shrinking /nix/store/hbsf166rfc05p5p19949q5mw5clc6wv2-libtorrent-rasterbar-1.1.9/lib/python2.7/site-packages/libtorrent.so
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hbsf166rfc05p5p19949q5mw5clc6wv2-libtorrent-rasterbar-1.1.9/lib
patching script interpreter paths in /nix/store/hbsf166rfc05p5p19949q5mw5clc6wv2-libtorrent-rasterbar-1.1.9
checking for references to /build in /nix/store/hbsf166rfc05p5p19949q5mw5clc6wv2-libtorrent-rasterbar-1.1.9...
/nix/store/hbsf166rfc05p5p19949q5mw5clc6wv2-libtorrent-rasterbar-1.1.9
```
