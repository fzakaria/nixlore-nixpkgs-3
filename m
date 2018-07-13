From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] talloc: 2.1.13 -> 2.1.14
Date: Fri, 13 Jul 2018 02:00:52 +0000
Message-ID: <43453.c404702941@nixpkgs.nixlore.dev>
In-Reply-To: <43453@nixpkgs.nixlore.dev>
References: <43453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43453#issuecomment-404702941
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43453&attempt_id=fd9f79e9-1784-49b7-abcd-116da0a7c436)

Attempted: talloc

Partial log (click to expand)
```
shrinking /nix/store/bxcf196bgif8p9y37p5126mbkzfp8ag8-talloc-2.1.14/lib/libpytalloc-util.so.2.1.14
shrinking /nix/store/bxcf196bgif8p9y37p5126mbkzfp8ag8-talloc-2.1.14/lib/python2.7/site-packages/talloc.so
shrinking /nix/store/bxcf196bgif8p9y37p5126mbkzfp8ag8-talloc-2.1.14/lib/libtalloc-compat1-2.1.14.so
shrinking /nix/store/bxcf196bgif8p9y37p5126mbkzfp8ag8-talloc-2.1.14/lib/libtalloc.so.2.1.14
gzipping man pages under /nix/store/bxcf196bgif8p9y37p5126mbkzfp8ag8-talloc-2.1.14/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bxcf196bgif8p9y37p5126mbkzfp8ag8-talloc-2.1.14/lib
patching script interpreter paths in /nix/store/bxcf196bgif8p9y37p5126mbkzfp8ag8-talloc-2.1.14
checking for references to /build in /nix/store/bxcf196bgif8p9y37p5126mbkzfp8ag8-talloc-2.1.14...
/nix/store/bxcf196bgif8p9y37p5126mbkzfp8ag8-talloc-2.1.14
```
