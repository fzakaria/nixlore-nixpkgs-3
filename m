From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-engines.libpinyin: 1.9.2 -> 1.9.3
Date: Tue, 20 Mar 2018 16:57:55 +0000
Message-ID: <37445.c374675175@nixpkgs.nixlore.dev>
In-Reply-To: <37445@nixpkgs.nixlore.dev>
References: <37445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37445#issuecomment-374675175
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37445&attempt_id=6d480928-3147-45ac-aa3d-394566c5781c)

Attempted: ibus-engines.libpinyin

Partial log (click to expand)
```
   Compiling rustc_const_math v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_const_math)
   Compiling proc_macro v0.0.0 (file:///build/rustc-1.24.0-src/src/libproc_macro)
   Compiling syntax_ext v0.0.0 (file:///build/rustc-1.24.0-src/src/libsyntax_ext)
building of '/nix/store/6mm6pr840z429p4l9mk62gh7mr6khj3k-rustc-1.24.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/wsycxxpy4fin6rmfmx67n1b5pdzjww20-cargo-0.24.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/byqkqqkjq1m38ikbxxrirk81d0wr4qns-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/azb669rka042skzps2bpc7m7bs1r5afm-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jxmk923k1m796jjgcrv16dkk18ks24fw-ibus-1.5.17.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/sns1x6bddnp2wqkz6iqzdq4d9ccdljk3-ibus-libpinyin-1.9.3.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/sns1x6bddnp2wqkz6iqzdq4d9ccdljk3-ibus-libpinyin-1.9.3.drv' failed
```
