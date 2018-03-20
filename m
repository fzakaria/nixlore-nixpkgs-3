From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enlightenment.enlightenment: 0.22.1 -> 0.22.2
Date: Tue, 20 Mar 2018 10:03:21 +0000
Message-ID: <37421.c374540511@nixpkgs.nixlore.dev>
In-Reply-To: <37421@nixpkgs.nixlore.dev>
References: <37421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37421#issuecomment-374540511
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37421&attempt_id=2b3b2c3b-deef-4262-9ec8-9eb098fa3d61)

Attempted: enlightenment.enlightenment

Partial log (click to expand)
```
   Compiling rustc_trans_utils v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_trans_utils)
   Compiling rustc_passes v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_passes)
   Compiling rustc_mir v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_mir)
   Compiling rustc_lint v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_lint)
building of '/nix/store/6mm6pr840z429p4l9mk62gh7mr6khj3k-rustc-1.24.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/wsycxxpy4fin6rmfmx67n1b5pdzjww20-cargo-0.24.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/byqkqqkjq1m38ikbxxrirk81d0wr4qns-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/kk4f07dr4m9lhn6xp7j1rfhapnpy7vfs-efl-1.20.6.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/g97m4pbb4jg309rvip54mmsll28lb8c9-enlightenment-0.22.2.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/g97m4pbb4jg309rvip54mmsll28lb8c9-enlightenment-0.22.2.drv' failed
```
