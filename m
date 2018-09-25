From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boehmgc: 7.6.6 -> 8.0.0
Date: Tue, 25 Sep 2018 15:48:00 +0000
Message-ID: <47342.c424397553@nixpkgs.nixlore.dev>
In-Reply-To: <47342@nixpkgs.nixlore.dev>
References: <47342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47342#issuecomment-424397553
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47342&attempt_id=39b27f4e-0ccd-45f8-b980-057599249a92)

Attempted: boehmgc

Partial log (click to expand)
```
gzipping man pages under /nix/store/1w0kavlzcvrwblpmx2z2s2il5i793ss1-boehm-gc-8.0.0/share/man/
strip is /nix/store/4w56qihlrddav67p7d1vy5qkyayaqw11-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/1w0kavlzcvrwblpmx2z2s2il5i793ss1-boehm-gc-8.0.0/lib
patching script interpreter paths in /nix/store/1w0kavlzcvrwblpmx2z2s2il5i793ss1-boehm-gc-8.0.0
strip is /nix/store/4w56qihlrddav67p7d1vy5qkyayaqw11-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/y049s2jv45yilq8fdgnpv368xm8hpjqf-boehm-gc-8.0.0-dev/lib
patching script interpreter paths in /nix/store/y049s2jv45yilq8fdgnpv368xm8hpjqf-boehm-gc-8.0.0-dev
strip is /nix/store/4w56qihlrddav67p7d1vy5qkyayaqw11-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/xfyhbv52w85d558p4wxwkww5v8ikwkvg-boehm-gc-8.0.0-doc
/nix/store/1w0kavlzcvrwblpmx2z2s2il5i793ss1-boehm-gc-8.0.0
```
