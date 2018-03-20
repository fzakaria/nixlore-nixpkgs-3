From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-engines.table-others: 1.3.7 -> 1.3.9
Date: Tue, 20 Mar 2018 14:57:39 +0000
Message-ID: <37448.c374628913@nixpkgs.nixlore.dev>
In-Reply-To: <37448@nixpkgs.nixlore.dev>
References: <37448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37448#issuecomment-374628913
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37448&attempt_id=a0528704-8cd9-492f-8877-09bf3bdaba58)

Attempted: ibus-engines.table-others

Partial log (click to expand)
```
   Compiling proc_macro v0.0.0 (file:///build/rustc-1.24.0-src/src/libproc_macro)
   Compiling syntax_ext v0.0.0 (file:///build/rustc-1.24.0-src/src/libsyntax_ext)
building of '/nix/store/6mm6pr840z429p4l9mk62gh7mr6khj3k-rustc-1.24.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/wsycxxpy4fin6rmfmx67n1b5pdzjww20-cargo-0.24.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/byqkqqkjq1m38ikbxxrirk81d0wr4qns-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/azb669rka042skzps2bpc7m7bs1r5afm-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jxmk923k1m796jjgcrv16dkk18ks24fw-ibus-1.5.17.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ljxm1d4yxhazmfyds3baacy2idsmmigr-ibus-table-1.9.16.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/4b9wh04kyd1q9rjzm97y3k7r787jpmm2-ibus-table-others-1.3.9.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/4b9wh04kyd1q9rjzm97y3k7r787jpmm2-ibus-table-others-1.3.9.drv' failed
```
