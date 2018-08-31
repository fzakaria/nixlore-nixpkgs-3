From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podofo: patch for compatibility with cmake 3.12
Date: Fri, 31 Aug 2018 11:55:26 +0000
Message-ID: <45857.c417641620@nixpkgs.nixlore.dev>
In-Reply-To: <45857@nixpkgs.nixlore.dev>
References: <45857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45857#issuecomment-417641620
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45857&attempt_id=8f06adb3-0c94-4ad7-81ae-7ef0806c46c1)

Attempted: podofo

Partial log (click to expand)
```
shrinking /nix/store/s824bn17jvpgm8ggnfm71an6zwmchqw0-podofo-0.9.6/bin/podofocountpages
shrinking /nix/store/s824bn17jvpgm8ggnfm71an6zwmchqw0-podofo-0.9.6/bin/podofocolor
shrinking /nix/store/s824bn17jvpgm8ggnfm71an6zwmchqw0-podofo-0.9.6/bin/podofobox
shrinking /nix/store/s824bn17jvpgm8ggnfm71an6zwmchqw0-podofo-0.9.6/lib/libpodofo.so.0.9.6
gzipping man pages under /nix/store/s824bn17jvpgm8ggnfm71an6zwmchqw0-podofo-0.9.6/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/s824bn17jvpgm8ggnfm71an6zwmchqw0-podofo-0.9.6/lib  /nix/store/s824bn17jvpgm8ggnfm71an6zwmchqw0-podofo-0.9.6/bin
patching script interpreter paths in /nix/store/s824bn17jvpgm8ggnfm71an6zwmchqw0-podofo-0.9.6
checking for references to /build in /nix/store/s824bn17jvpgm8ggnfm71an6zwmchqw0-podofo-0.9.6...
/nix/store/s824bn17jvpgm8ggnfm71an6zwmchqw0-podofo-0.9.6
```
