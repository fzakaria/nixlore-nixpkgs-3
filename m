From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lrcalc: init at 1.2
Date: Thu, 19 Apr 2018 06:37:49 +0000
Message-ID: <38755.c382626911@nixpkgs.nixlore.dev>
In-Reply-To: <38755@nixpkgs.nixlore.dev>
References: <38755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38755#issuecomment-382626911
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38755&attempt_id=0695d5ec-0639-4d89-aa28-a62f3b2c3567)

Attempted: lrcalc

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/91yyx1njkbh1bn2h35dcxz3a7vj146f7-lrcalc-1.2
shrinking /nix/store/91yyx1njkbh1bn2h35dcxz3a7vj146f7-lrcalc-1.2/bin/schubmult
shrinking /nix/store/91yyx1njkbh1bn2h35dcxz3a7vj146f7-lrcalc-1.2/bin/lrcalc
shrinking /nix/store/91yyx1njkbh1bn2h35dcxz3a7vj146f7-lrcalc-1.2/lib/liblrcalc.so.1.0.1
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/91yyx1njkbh1bn2h35dcxz3a7vj146f7-lrcalc-1.2/lib  /nix/store/91yyx1njkbh1bn2h35dcxz3a7vj146f7-lrcalc-1.2/bin
patching script interpreter paths in /nix/store/91yyx1njkbh1bn2h35dcxz3a7vj146f7-lrcalc-1.2
checking for references to /build in /nix/store/91yyx1njkbh1bn2h35dcxz3a7vj146f7-lrcalc-1.2...
/nix/store/91yyx1njkbh1bn2h35dcxz3a7vj146f7-lrcalc-1.2
```
