From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calc: 2.12.6.6 -> 2.12.6.8
Date: Wed, 03 Oct 2018 23:24:35 +0000
Message-ID: <47831.c426835780@nixpkgs.nixlore.dev>
In-Reply-To: <47831@nixpkgs.nixlore.dev>
References: <47831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47831#issuecomment-426835780
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47831&attempt_id=fcf7ec03-d459-42a3-9c65-e3b1e3ffaaf3)

Attempted: calc

Partial log (click to expand)
```
installed /nix/store/6x1bm4sbbgdqsq0804aq76pgiq1bhkar-calc-2.12.6.8/include/have_rusage.h
installed /nix/store/6x1bm4sbbgdqsq0804aq76pgiq1bhkar-calc-2.12.6.8/include/have_strdup.h
installed /nix/store/6x1bm4sbbgdqsq0804aq76pgiq1bhkar-calc-2.12.6.8/include/have_unused.h
installed /nix/store/6x1bm4sbbgdqsq0804aq76pgiq1bhkar-calc-2.12.6.8/share/man/man1/calc.1
post-installation fixup
gzipping man pages under /nix/store/6x1bm4sbbgdqsq0804aq76pgiq1bhkar-calc-2.12.6.8/share/man/
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/6x1bm4sbbgdqsq0804aq76pgiq1bhkar-calc-2.12.6.8/lib  /nix/store/6x1bm4sbbgdqsq0804aq76pgiq1bhkar-calc-2.12.6.8/bin
patching script interpreter paths in /nix/store/6x1bm4sbbgdqsq0804aq76pgiq1bhkar-calc-2.12.6.8
/nix/store/6x1bm4sbbgdqsq0804aq76pgiq1bhkar-calc-2.12.6.8
```
