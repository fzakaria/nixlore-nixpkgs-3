From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calc: 2.12.6.6 -> 2.12.6.8
Date: Wed, 03 Oct 2018 23:24:52 +0000
Message-ID: <47831.c426835827@nixpkgs.nixlore.dev>
In-Reply-To: <47831@nixpkgs.nixlore.dev>
References: <47831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47831#issuecomment-426835827
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47831&attempt_id=ccf3c37b-88ba-4544-9770-3995db6c61a7)

Attempted: calc

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/q9y79h79w9kklrs988i5vs9c1ncdnwy4-calc-2.12.6.8
shrinking /nix/store/q9y79h79w9kklrs988i5vs9c1ncdnwy4-calc-2.12.6.8/lib/libcustcalc.so.2.12.6.8
shrinking /nix/store/q9y79h79w9kklrs988i5vs9c1ncdnwy4-calc-2.12.6.8/lib/libcalc.so.2.12.6.8
shrinking /nix/store/q9y79h79w9kklrs988i5vs9c1ncdnwy4-calc-2.12.6.8/bin/calc
gzipping man pages under /nix/store/q9y79h79w9kklrs988i5vs9c1ncdnwy4-calc-2.12.6.8/share/man/
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q9y79h79w9kklrs988i5vs9c1ncdnwy4-calc-2.12.6.8/lib  /nix/store/q9y79h79w9kklrs988i5vs9c1ncdnwy4-calc-2.12.6.8/bin
patching script interpreter paths in /nix/store/q9y79h79w9kklrs988i5vs9c1ncdnwy4-calc-2.12.6.8
checking for references to /build in /nix/store/q9y79h79w9kklrs988i5vs9c1ncdnwy4-calc-2.12.6.8...
/nix/store/q9y79h79w9kklrs988i5vs9c1ncdnwy4-calc-2.12.6.8
```
