From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] pythonPackages.cvxopt: fix transient test failure
Date: Tue, 03 Jul 2018 15:42:09 +0000
Message-ID: <42918.c402202027@nixpkgs.nixlore.dev>
In-Reply-To: <42918@nixpkgs.nixlore.dev>
References: <42918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42918#issuecomment-402202027
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42918&attempt_id=19f7ca46-1d75-42b8-9ae4-2413df42a83e)

Attempted: sage.lib

Partial log (click to expand)
```
shrinking /nix/store/7xnvcgf22cd7alv48fwary42smbh8554-python2.7-sagelib-8.2/lib/python2.7/site-packages/sage/rings/finite_rings/element_base.so
shrinking /nix/store/7xnvcgf22cd7alv48fwary42smbh8554-python2.7-sagelib-8.2/lib/python2.7/site-packages/sage/rings/finite_rings/hom_finite_field.so
shrinking /nix/store/7xnvcgf22cd7alv48fwary42smbh8554-python2.7-sagelib-8.2/lib/python2.7/site-packages/sage/rings/finite_rings/finite_field_base.so
shrinking /nix/store/7xnvcgf22cd7alv48fwary42smbh8554-python2.7-sagelib-8.2/lib/python2.7/site-packages/sage/rings/finite_rings/hom_finite_field_givaro.so
shrinking /nix/store/7xnvcgf22cd7alv48fwary42smbh8554-python2.7-sagelib-8.2/lib/python2.7/site-packages/sage/functions/prime_pi.so
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7xnvcgf22cd7alv48fwary42smbh8554-python2.7-sagelib-8.2/lib
patching script interpreter paths in /nix/store/7xnvcgf22cd7alv48fwary42smbh8554-python2.7-sagelib-8.2
checking for references to /build in /nix/store/7xnvcgf22cd7alv48fwary42smbh8554-python2.7-sagelib-8.2...
/nix/store/7xnvcgf22cd7alv48fwary42smbh8554-python2.7-sagelib-8.2
```
