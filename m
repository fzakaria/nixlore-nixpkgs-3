From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix androidndk "ensure unaffected test"
Date: Wed, 01 Aug 2018 19:32:22 +0000
Message-ID: <44308.c409694563@nixpkgs.nixlore.dev>
In-Reply-To: <44308@nixpkgs.nixlore.dev>
References: <44308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44308#issuecomment-409694563
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44308&attempt_id=5cc10793-13ac-49c2-b132-e10794642bd3)

Attempted: libgcrypt, libtasn1, llvm, lzip, polkit

The following builds were skipped because they don't evaluate on x86_64-darwin: libapparmor

Partial log (click to expand)
```
cannot build derivation '/nix/store/sf60bsis952nar7vbnh9d51y0nq1283h-absolute_gir_path.patch.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/6hp4vazjn37klaqz4jwd5ja4hjs19mwl-harfbuzz-1.8.2.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/4q5dg68czald8hnx8rwzbh4v95725d9h-gobject-introspection-1.56.0.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/f307wlza5a297pj71mm5z5g4q6qv462c-harfbuzz-icu-1.8.2.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/qf2091yb5k36f495hpmnk468ymi5wpya-texlive-core-big.bin-2017.drv': 17 dependencies couldn't be built
cannot build derivation '/nix/store/kwn6405qvbf2p0lvl1chynbczmqsl01m-texlive-combined-2017.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/m9vlsi0552l638c096i8fqpm2akcyppw-dblatex-0.3.10.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/nbnsz28aivyq38klkgsn3gfwm6jiw7gw-gtk-doc-1.28.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/ybahhr0x52ahzm814xrn7fva6q7gpz3i-polkit-0.113.drv': 13 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/3pz93dxlhp79b9n14gcba9rmaagasvk7-libtasn1-4.13.drv', '/nix/store/5nxjm9sgk3wx3sqdp8ck5sb7rfnfgw6i-libgcrypt-1.8.3.drv', '/nix/store/k70jbvwznnm3y7lg4k91pwm7bb8qv3f5-lzip-1.20.drv', '/nix/store/wckjhnfxcp5h1lk4xzjzsp27pjvl4hz0-llvm-5.0.2.drv', '/nix/store/ybahhr0x52ahzm814xrn7fva6q7gpz3i-polkit-0.113.drv' failed
```
