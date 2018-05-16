From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpack: fix up broken paths
Date: Wed, 16 May 2018 13:29:50 +0000
Message-ID: <40591.c389518813@nixpkgs.nixlore.dev>
In-Reply-To: <40591@nixpkgs.nixlore.dev>
References: <40591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40591#issuecomment-389518813
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40591&attempt_id=ca756bae-c8bc-41da-931a-108fcec5daf4)

Attempted: mpack

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/djaq753329njmxrdb27c0lp8g4bm9xi8-mpack-1.6/man to /nix/store/djaq753329njmxrdb27c0lp8g4bm9xi8-mpack-1.6/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/djaq753329njmxrdb27c0lp8g4bm9xi8-mpack-1.6
shrinking /nix/store/djaq753329njmxrdb27c0lp8g4bm9xi8-mpack-1.6/bin/mpack
shrinking /nix/store/djaq753329njmxrdb27c0lp8g4bm9xi8-mpack-1.6/bin/munpack
gzipping man pages under /nix/store/djaq753329njmxrdb27c0lp8g4bm9xi8-mpack-1.6/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/djaq753329njmxrdb27c0lp8g4bm9xi8-mpack-1.6/bin
patching script interpreter paths in /nix/store/djaq753329njmxrdb27c0lp8g4bm9xi8-mpack-1.6
checking for references to /build in /nix/store/djaq753329njmxrdb27c0lp8g4bm9xi8-mpack-1.6...
```
