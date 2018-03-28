From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-calc: 1.20.0 -> 1.20.1
Date: Wed, 28 Mar 2018 12:21:54 +0000
Message-ID: <37983.c376866936@nixpkgs.nixlore.dev>
In-Reply-To: <37983@nixpkgs.nixlore.dev>
References: <37983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37983#issuecomment-376866936
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37983&attempt_id=0b1c08f6-c512-49ca-ac84-1327ea259318)

Attempted: mate.mate-calc

Partial log (click to expand)
```
   Compiling rls-data v0.14.0
   Compiling syntax_pos v0.0.0 (file:///build/rustc-1.24.0-src/src/libsyntax_pos)
   Compiling rustc_errors v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_errors)
   Compiling backtrace v0.3.4
building of '/nix/store/hbh7hc1fmhgrf854fw2adjxzfq4dlvjx-rustc-1.24.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/141qh0sk0wj978wq7p03k61lzgaay8rd-cargo-0.24.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/pgqs1hs22yjrj6i2wqzcmk9sbz35rx1d-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/f2vxqfkhjikz95k9zmirpflx6kyfqgjf-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/46s73ff3xka4gr6kapwlad9gnqfzavs7-mate-calc-1.20.1.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/46s73ff3xka4gr6kapwlad9gnqfzavs7-mate-calc-1.20.1.drv' failed
```
