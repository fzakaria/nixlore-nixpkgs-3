From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-panel: 1.20.0 -> 1.20.1
Date: Wed, 28 Mar 2018 13:22:00 +0000
Message-ID: <37982.c376884251@nixpkgs.nixlore.dev>
In-Reply-To: <37982@nixpkgs.nixlore.dev>
References: <37982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37982#issuecomment-376884251
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37982&attempt_id=84581e5f-9381-46df-a375-d2a518a64066)

Attempted: mate.mate-panel

Partial log (click to expand)
```
   Compiling rustc_const_math v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_const_math)
   Compiling proc_macro v0.0.0 (file:///build/rustc-1.24.0-src/src/libproc_macro)
   Compiling syntax_ext v0.0.0 (file:///build/rustc-1.24.0-src/src/libsyntax_ext)
building of '/nix/store/hbh7hc1fmhgrf854fw2adjxzfq4dlvjx-rustc-1.24.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/141qh0sk0wj978wq7p03k61lzgaay8rd-cargo-0.24.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/pgqs1hs22yjrj6i2wqzcmk9sbz35rx1d-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/f2vxqfkhjikz95k9zmirpflx6kyfqgjf-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7lpdai2dwccfwmswiwqp6cpp48pm07jr-mate-desktop-1.20.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/grwcmlwijbfr1gpbvv9rw7wr65laiq1x-mate-panel-1.20.1.drv': 3 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/grwcmlwijbfr1gpbvv9rw7wr65laiq1x-mate-panel-1.20.1.drv' failed
```
