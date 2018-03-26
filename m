From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neomutt: 20180223 -> 20180323
Date: Mon, 26 Mar 2018 02:55:47 +0000
Message-ID: <37833.c376032509@nixpkgs.nixlore.dev>
In-Reply-To: <37833@nixpkgs.nixlore.dev>
References: <37833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37833#issuecomment-376032509
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37833&attempt_id=69fc8dfd-31b6-40c3-b0d5-f1ac24577611)

Attempted: neomutt

Partial log (click to expand)
```
   Compiling rustc_trans_utils v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_trans_utils)
   Compiling rustc_resolve v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_resolve)
building of '/nix/store/6mm6pr840z429p4l9mk62gh7mr6khj3k-rustc-1.24.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/68kg61kq3qlbfxdjan2s7hrd0fidyxri-cargo-0.24.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2fvhpqf8jjcdzvifkpipb5r41pwvxl2d-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/92wjazfxwjpwv6zkqr6xkdxcy1illhny-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/crcmgcgk9q8s2mjj595hn5104xiwdhvi-emacs-25.3.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/m3l8q632309jla2dgszyvmw5ib2hlil1-notmuch-0.26.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/r7nba9az4k0ayc2rkma7wrpjp9pl87x4-neomutt-20180323.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/r7nba9az4k0ayc2rkma7wrpjp9pl87x4-neomutt-20180323.drv' failed
```
