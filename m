From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unixODBC: 2.3.6 -> 2.3.7
Date: Thu, 16 Aug 2018 19:04:42 +0000
Message-ID: <45133.c413651985@nixpkgs.nixlore.dev>
In-Reply-To: <45133@nixpkgs.nixlore.dev>
References: <45133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45133#issuecomment-413651985
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45133&attempt_id=c7d5ece7-f84e-45f6-ad41-eed07dada09d)

Attempted: unixODBC

Partial log (click to expand)
```
make[2]: [Makefile:966: install-data-am] Error 1 (ignored)
cp unixodbc_conf.h /nix/store/l9mvrk0ax6ys29s21a1p4smnb3165xqj-unixODBC-2.3.7/include/unixodbc_conf.h
make[2]: Leaving directory '/private/tmp/nix-build-unixODBC-2.3.7.drv-0/unixODBC-2.3.7'
make[1]: Leaving directory '/private/tmp/nix-build-unixODBC-2.3.7.drv-0/unixODBC-2.3.7'
post-installation fixup
/nix/store/l9mvrk0ax6ys29s21a1p4smnb3165xqj-unixODBC-2.3.7
gzipping man pages under /nix/store/l9mvrk0ax6ys29s21a1p4smnb3165xqj-unixODBC-2.3.7/share/man/
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/l9mvrk0ax6ys29s21a1p4smnb3165xqj-unixODBC-2.3.7/lib  /nix/store/l9mvrk0ax6ys29s21a1p4smnb3165xqj-unixODBC-2.3.7/bin
patching script interpreter paths in /nix/store/l9mvrk0ax6ys29s21a1p4smnb3165xqj-unixODBC-2.3.7
```
