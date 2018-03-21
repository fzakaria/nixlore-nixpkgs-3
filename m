From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpd_clientlib: 2.13 -> 2.14
Date: Wed, 21 Mar 2018 20:30:08 +0000
Message-ID: <37477.c375085136@nixpkgs.nixlore.dev>
In-Reply-To: <37477@nixpkgs.nixlore.dev>
References: <37477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37477#issuecomment-375085136
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37477&attempt_id=7ad670f1-c125-41d0-91a9-c4a77904efe2)

Attempted: mpd_clientlib

Partial log (click to expand)
```
Installing /build/source/vapi/libmpdclient.vapi to /nix/store/43q4vgsalhqy0x15z82dsyg5by2zbc1m-libmpdclient-2.14/share/vala/vapi
Installing /build/source/build/meson-private/libmpdclient.pc to /nix/store/43q4vgsalhqy0x15z82dsyg5by2zbc1m-libmpdclient-2.14/lib/pkgconfig
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/43q4vgsalhqy0x15z82dsyg5by2zbc1m-libmpdclient-2.14
shrinking /nix/store/43q4vgsalhqy0x15z82dsyg5by2zbc1m-libmpdclient-2.14/lib/libmpdclient.so.2.14
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/43q4vgsalhqy0x15z82dsyg5by2zbc1m-libmpdclient-2.14/lib
patching script interpreter paths in /nix/store/43q4vgsalhqy0x15z82dsyg5by2zbc1m-libmpdclient-2.14
checking for references to /build in /nix/store/43q4vgsalhqy0x15z82dsyg5by2zbc1m-libmpdclient-2.14...
/nix/store/43q4vgsalhqy0x15z82dsyg5by2zbc1m-libmpdclient-2.14
```
