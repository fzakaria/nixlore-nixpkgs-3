From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-power-manager: 1.20.0 -> 1.20.1
Date: Wed, 28 Mar 2018 17:22:24 +0000
Message-ID: <37990.c376967221@nixpkgs.nixlore.dev>
In-Reply-To: <37990@nixpkgs.nixlore.dev>
References: <37990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37990#issuecomment-376967221
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37990&attempt_id=b68833d4-d7f9-4503-be1b-02f10e4d48d8)

Attempted: mate.mate-power-manager

Partial log (click to expand)
```
   Compiling rustc_const_math v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_const_math)
   Compiling syntax_ext v0.0.0 (file:///build/rustc-1.24.0-src/src/libsyntax_ext)
building of '/nix/store/hbh7hc1fmhgrf854fw2adjxzfq4dlvjx-rustc-1.24.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/141qh0sk0wj978wq7p03k61lzgaay8rd-cargo-0.24.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/pgqs1hs22yjrj6i2wqzcmk9sbz35rx1d-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/f2vxqfkhjikz95k9zmirpflx6kyfqgjf-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7lpdai2dwccfwmswiwqp6cpp48pm07jr-mate-desktop-1.20.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vikm2shas5bxjg9a8zj7348hrdmncmw0-mate-panel-1.20.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/hsdhpm8s6wl2k1qpx65f93g6lwqn69h5-mate-power-manager-1.20.1.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/hsdhpm8s6wl2k1qpx65f93g6lwqn69h5-mate-power-manager-1.20.1.drv' failed
```
