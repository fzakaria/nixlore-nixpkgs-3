From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] megatools: v2017-10-26 -> v1.10.2
Date: Tue, 07 Aug 2018 21:09:02 +0000
Message-ID: <44597.c411203283@nixpkgs.nixlore.dev>
In-Reply-To: <44597@nixpkgs.nixlore.dev>
References: <44597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44597#issuecomment-411203283
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44597&attempt_id=01dd4615-840b-40b5-bab8-994d1b6b09ca)

Attempted: megatools

Partial log (click to expand)
```
   Compiling syntax_pos v0.0.0 (file:///build/rustc-1.27.0-src/src/libsyntax_pos)
   Compiling arena v0.0.0 (file:///build/rustc-1.27.0-src/src/libarena)
   Compiling backtrace v0.3.6
   Compiling rustc_errors v0.0.0 (file:///build/rustc-1.27.0-src/src/librustc_errors)
building of '/nix/store/nzxz2hn6ssvanp1v6ayprfbprlvx1sf3-rustc-1.27.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/746np0zvbhpa2sr6vkkkpnwsgb9dxdga-cargo-1.27.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/q28r339dz25l1mmw8rfbkz1ldcczwzmj-librsvg-2.42.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/y3j81m2w0m8ziyz6c0an81icgrxfxh31-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/w8fglswqknnkgr3kii11k4rwayn3y1d7-megatools-1.10.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/w8fglswqknnkgr3kii11k4rwayn3y1d7-megatools-1.10.2.drv' failed
```
