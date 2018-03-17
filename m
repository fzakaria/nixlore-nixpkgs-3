From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pidgin-sipe: 1.23.0 -> 1.23.2
Date: Sat, 17 Mar 2018 14:09:25 +0000
Message-ID: <37240.c373922833@nixpkgs.nixlore.dev>
In-Reply-To: <37240@nixpkgs.nixlore.dev>
References: <37240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37240#issuecomment-373922833
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37240&attempt_id=470c75ca-4266-4a6d-8094-3afb9568c9da)

Attempted: pidgin-sipe

Partial log (click to expand)
```
shrinking /nix/store/9i5g4k2g8kcxniy35nw6k5ynhpy0nq12-farstream-0.2.8/lib/gstreamer-1.0/libfsrtpconference.so
shrinking /nix/store/9i5g4k2g8kcxniy35nw6k5ynhpy0nq12-farstream-0.2.8/lib/gstreamer-1.0/libfsrawconference.so
shrinking /nix/store/9i5g4k2g8kcxniy35nw6k5ynhpy0nq12-farstream-0.2.8/lib/libfarstream-0.2.so.5.1.0
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/9i5g4k2g8kcxniy35nw6k5ynhpy0nq12-farstream-0.2.8/lib
patching script interpreter paths in /nix/store/9i5g4k2g8kcxniy35nw6k5ynhpy0nq12-farstream-0.2.8
checking for references to /build in /nix/store/9i5g4k2g8kcxniy35nw6k5ynhpy0nq12-farstream-0.2.8...
cannot build derivation '/nix/store/5mcxqx25gqy4rk4ckc3jyzlskpfxmsja-pidgin-2.12.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/lihbahxk327id4d9myz6z2900plx09bv-pidgin-sipe-1.23.2.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/lihbahxk327id4d9myz6z2900plx09bv-pidgin-sipe-1.23.2.drv' failed
```
