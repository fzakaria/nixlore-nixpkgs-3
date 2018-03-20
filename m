From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-engines.table: 1.9.16 -> 1.9.18
Date: Tue, 20 Mar 2018 15:57:48 +0000
Message-ID: <37446.c374652067@nixpkgs.nixlore.dev>
In-Reply-To: <37446@nixpkgs.nixlore.dev>
References: <37446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37446#issuecomment-374652067
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37446&attempt_id=c01dc14c-27b2-44ed-9c81-076c52ffeddd)

Attempted: ibus-engines.table

Partial log (click to expand)
```
   Compiling syntax_pos v0.0.0 (file:///build/rustc-1.24.0-src/src/libsyntax_pos)
   Compiling rustc_errors v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_errors)
   Compiling backtrace v0.3.4
building of '/nix/store/6mm6pr840z429p4l9mk62gh7mr6khj3k-rustc-1.24.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/wsycxxpy4fin6rmfmx67n1b5pdzjww20-cargo-0.24.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/byqkqqkjq1m38ikbxxrirk81d0wr4qns-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/azb669rka042skzps2bpc7m7bs1r5afm-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jxmk923k1m796jjgcrv16dkk18ks24fw-ibus-1.5.17.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/8slvxj0wzn12pbc79kffbk057rgf9jf6-ibus-table-1.9.18.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/8slvxj0wzn12pbc79kffbk057rgf9jf6-ibus-table-1.9.18.drv' failed
```
