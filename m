From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libisoburn: 1.4.8 -> 1.5.0
Date: Wed, 03 Oct 2018 17:29:20 +0000
Message-ID: <47781.c426725536@nixpkgs.nixlore.dev>
In-Reply-To: <47781@nixpkgs.nixlore.dev>
References: <47781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47781#issuecomment-426725536
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47781&attempt_id=53e5d1d0-542e-4a99-9aae-b39a1cbc879a)

Attempted: libisoburn

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/s1vydfhfw0av51w64d6flxrlxgcqh61l-libisoburn-1.5.0
shrinking /nix/store/s1vydfhfw0av51w64d6flxrlxgcqh61l-libisoburn-1.5.0/bin/xorriso
shrinking /nix/store/s1vydfhfw0av51w64d6flxrlxgcqh61l-libisoburn-1.5.0/lib/libisoburn.so.1.107.0
gzipping man pages under /nix/store/s1vydfhfw0av51w64d6flxrlxgcqh61l-libisoburn-1.5.0/share/man/
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/s1vydfhfw0av51w64d6flxrlxgcqh61l-libisoburn-1.5.0/lib  /nix/store/s1vydfhfw0av51w64d6flxrlxgcqh61l-libisoburn-1.5.0/bin
patching script interpreter paths in /nix/store/s1vydfhfw0av51w64d6flxrlxgcqh61l-libisoburn-1.5.0
checking for references to /build in /nix/store/s1vydfhfw0av51w64d6flxrlxgcqh61l-libisoburn-1.5.0...
/nix/store/s1vydfhfw0av51w64d6flxrlxgcqh61l-libisoburn-1.5.0
```
