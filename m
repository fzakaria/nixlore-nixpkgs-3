From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cypari2: 1.1.4 -> 1.2.1
Date: Fri, 13 Jul 2018 21:08:20 +0000
Message-ID: <43496.c404954516@nixpkgs.nixlore.dev>
In-Reply-To: <43496@nixpkgs.nixlore.dev>
References: <43496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43496#issuecomment-404954516
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43496&attempt_id=6e020715-2aa5-4106-bf22-f5a0b39c79c4)

Attempted: sage.lib

The following builds were skipped because they don't evaluate on x86_64-linux: cypari2

Partial log (click to expand)
```
shrinking /nix/store/4ax8kky3lhnzykk1gaqkf2a93l167yf8-python2.7-sagelib-8.2/lib/python2.7/site-packages/sage/categories/category_cy_helper.so
shrinking /nix/store/4ax8kky3lhnzykk1gaqkf2a93l167yf8-python2.7-sagelib-8.2/lib/python2.7/site-packages/sage/categories/examples/semigroups_cython.so
shrinking /nix/store/4ax8kky3lhnzykk1gaqkf2a93l167yf8-python2.7-sagelib-8.2/lib/python2.7/site-packages/sage/categories/map.so
shrinking /nix/store/4ax8kky3lhnzykk1gaqkf2a93l167yf8-python2.7-sagelib-8.2/lib/python2.7/site-packages/sage/categories/category_singleton.so
shrinking /nix/store/4ax8kky3lhnzykk1gaqkf2a93l167yf8-python2.7-sagelib-8.2/lib/python2.7/site-packages/sage/categories/action.so
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4ax8kky3lhnzykk1gaqkf2a93l167yf8-python2.7-sagelib-8.2/lib
patching script interpreter paths in /nix/store/4ax8kky3lhnzykk1gaqkf2a93l167yf8-python2.7-sagelib-8.2
checking for references to /build in /nix/store/4ax8kky3lhnzykk1gaqkf2a93l167yf8-python2.7-sagelib-8.2...
/nix/store/4ax8kky3lhnzykk1gaqkf2a93l167yf8-python2.7-sagelib-8.2
```
