From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] janeStreet: 0.9.0 -> 0.10.0 [WIP]
Date: Tue, 06 Mar 2018 19:40:06 +0000
Message-ID: <35439.c370902573@nixpkgs.nixlore.dev>
In-Reply-To: <35439@nixpkgs.nixlore.dev>
References: <35439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35439#issuecomment-370902573
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35439&attempt_id=feb60de8-f05a-4ff9-bf9a-859d074d0124)

Partial log (click to expand)
```
shrinking /nix/store/ajlvy8hj05ph50a47zvysvc0v5zn50bg-ocaml4.04.2-re2-0.10.1/lib/ocaml/4.04.2/site-lib/stubslibs/dllre2_stubs.so
shrinking /nix/store/ajlvy8hj05ph50a47zvysvc0v5zn50bg-ocaml4.04.2-re2-0.10.1/lib/ocaml/4.04.2/site-lib/re2/c/re2_c.cmxs
shrinking /nix/store/ajlvy8hj05ph50a47zvysvc0v5zn50bg-ocaml4.04.2-re2-0.10.1/lib/ocaml/4.04.2/site-lib/re2/re2.cmxs
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ajlvy8hj05ph50a47zvysvc0v5zn50bg-ocaml4.04.2-re2-0.10.1/lib
patching script interpreter paths in /nix/store/ajlvy8hj05ph50a47zvysvc0v5zn50bg-ocaml4.04.2-re2-0.10.1
checking for references to /build in /nix/store/ajlvy8hj05ph50a47zvysvc0v5zn50bg-ocaml4.04.2-re2-0.10.1...
cannot build derivation '/nix/store/nhh77gxxaajlq4lqc5k4xrpjc7ry6d39-ocaml4.04.2-core_extended-0.10.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/3h2568z057h71chsxk7g63k7kvczkrv6-ocaml4.04.2-patdiff-0.10.0.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/3h2568z057h71chsxk7g63k7kvczkrv6-ocaml4.04.2-patdiff-0.10.0.drv' failed
```
