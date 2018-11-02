From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bison: 3.1 -> 3.2.1
Date: Fri, 02 Nov 2018 09:58:21 +0000
Message-ID: <49454.c435328371@nixpkgs.nixlore.dev>
In-Reply-To: <49454@nixpkgs.nixlore.dev>
References: <49454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49454#issuecomment-435328371
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49454&attempt_id=98cda840-668c-4690-8f3d-aaab396c0a60)

Attempted: bison

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bljk8i0450kkgmh2p0js5dkmg3v4b590-bison-3.2
shrinking /nix/store/bljk8i0450kkgmh2p0js5dkmg3v4b590-bison-3.2/bin/bison
gzipping man pages under /nix/store/bljk8i0450kkgmh2p0js5dkmg3v4b590-bison-3.2/share/man/
strip is /nix/store/igz118b5gp7flcbqg6cwwm21pxsc7mi6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bljk8i0450kkgmh2p0js5dkmg3v4b590-bison-3.2/lib  /nix/store/bljk8i0450kkgmh2p0js5dkmg3v4b590-bison-3.2/bin
patching script interpreter paths in /nix/store/bljk8i0450kkgmh2p0js5dkmg3v4b590-bison-3.2
/nix/store/bljk8i0450kkgmh2p0js5dkmg3v4b590-bison-3.2/bin/yacc: interpreter directive changed from " /bin/sh" to "/nix/store/ncx1w6ny4mrkbrn0imy1j8inlhvbc9sr-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/bljk8i0450kkgmh2p0js5dkmg3v4b590-bison-3.2...
/nix/store/bljk8i0450kkgmh2p0js5dkmg3v4b590-bison-3.2
```
