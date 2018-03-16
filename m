From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-themes-standard: 3.22.3 -> 3.27.90
Date: Fri, 16 Mar 2018 20:26:29 +0000
Message-ID: <37191.c373835199@nixpkgs.nixlore.dev>
In-Reply-To: <37191@nixpkgs.nixlore.dev>
References: <37191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37191#issuecomment-373835199
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37191&attempt_id=15ab33b3-07ec-4515-903f-dff1c8b13d6a)

Attempted: gnome-themes-standard

Partial log (click to expand)
```
   Compiling rustc_passes v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_passes)
   Compiling rustc_save_analysis v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_save_analysis)
   Compiling rustc_privacy v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_privacy)
building of '/nix/store/6mm6pr840z429p4l9mk62gh7mr6khj3k-rustc-1.24.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/wsycxxpy4fin6rmfmx67n1b5pdzjww20-cargo-0.24.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/46dabb3yhvbzls28k7qhwvlxsm59sw04-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/pgakdnigpgzc4cfjvx9pfpalcbli5dm0-icon-naming-utils-0.8.90.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/pd5ihykb00pgxm3gn5mv0vb2s03brdap-adwaita-icon-theme-3.26.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/lykakq3y5j62yrz2jk79dfb917d1yfkg-gnome-themes-standard-3.27.90.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/lykakq3y5j62yrz2jk79dfb917d1yfkg-gnome-themes-standard-3.27.90.drv' failed
```
