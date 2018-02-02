From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastjet: Fix build w/clang5
Date: Fri, 02 Feb 2018 17:00:35 +0000
Message-ID: <34534.c362643192@nixpkgs.nixlore.dev>
In-Reply-To: <34534@nixpkgs.nixlore.dev>
References: <34534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34534#issuecomment-362643192
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34534&attempt_id=none)

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-sacrifice-1.0.0.drv-0/Sacrifice-1.0.0'
make[1]: Leaving directory '/private/tmp/nix-build-sacrifice-1.0.0.drv-0/Sacrifice-1.0.0'
post-installation fixup
strip is /nix/store/i1zz228nl3bljcbb83fq0rq7lr7nvv4y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/zrhv2nbv4ljzanw8apgvgp6l5n2sp558-sacrifice-1.0.0/lib  /nix/store/zrhv2nbv4ljzanw8apgvgp6l5n2sp558-sacrifice-1.0.0/bin
patching script interpreter paths in /nix/store/zrhv2nbv4ljzanw8apgvgp6l5n2sp558-sacrifice-1.0.0
/nix/store/4k9li0zv31c1i565xj1238ihzxbczgy0-fastjet-3.3.0
/nix/store/x6h44ks72zxzg9rxbwxfa7fknz92rw93-pythia-8.219
/nix/store/zrhv2nbv4ljzanw8apgvgp6l5n2sp558-sacrifice-1.0.0
```
