From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libskk: 1.0.3 -> 1.0.4
Date: Wed, 04 Jul 2018 06:25:43 +0000
Message-ID: <42997.c402376308@nixpkgs.nixlore.dev>
In-Reply-To: <42997@nixpkgs.nixlore.dev>
References: <42997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42997#issuecomment-402376308
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42997&attempt_id=cc84e4b2-dade-4d5e-a72b-ea4b92051fa3)

Attempted: libskk

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9a2va4xm0k5r8bl9j9jyb6h2am3z1nfk-libskk-1.0.4
shrinking /nix/store/9a2va4xm0k5r8bl9j9jyb6h2am3z1nfk-libskk-1.0.4/bin/skk
shrinking /nix/store/9a2va4xm0k5r8bl9j9jyb6h2am3z1nfk-libskk-1.0.4/lib/libskk.so.0.0.0
gzipping man pages under /nix/store/9a2va4xm0k5r8bl9j9jyb6h2am3z1nfk-libskk-1.0.4/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9a2va4xm0k5r8bl9j9jyb6h2am3z1nfk-libskk-1.0.4/lib  /nix/store/9a2va4xm0k5r8bl9j9jyb6h2am3z1nfk-libskk-1.0.4/bin
patching script interpreter paths in /nix/store/9a2va4xm0k5r8bl9j9jyb6h2am3z1nfk-libskk-1.0.4
checking for references to /build in /nix/store/9a2va4xm0k5r8bl9j9jyb6h2am3z1nfk-libskk-1.0.4...
/nix/store/9a2va4xm0k5r8bl9j9jyb6h2am3z1nfk-libskk-1.0.4
```
