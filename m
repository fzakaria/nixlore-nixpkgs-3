From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gobby5: fix build
Date: Wed, 08 Aug 2018 02:18:08 +0000
Message-ID: <44651.c411261615@nixpkgs.nixlore.dev>
In-Reply-To: <44651@nixpkgs.nixlore.dev>
References: <44651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44651#issuecomment-411261615
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44651&attempt_id=76c88bed-18cb-4cd9-bcd0-6968078b078c)

Attempted: gobby5, libinfinity

Partial log (click to expand)
```
   Compiling rls-span v0.4.0
   Compiling rls-data v0.15.0
   Compiling rustc_errors v0.0.0 (file:///build/rustc-1.27.0-src/src/librustc_errors)
   Compiling backtrace v0.3.6
building of '/nix/store/nzxz2hn6ssvanp1v6ayprfbprlvx1sf3-rustc-1.27.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/746np0zvbhpa2sr6vkkkpnwsgb9dxdga-cargo-1.27.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/q28r339dz25l1mmw8rfbkz1ldcczwzmj-librsvg-2.42.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/y3j81m2w0m8ziyz6c0an81icgrxfxh31-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/k1wkgyqvf1ii7s1pjig7xp3lym6kf7f6-gobby-unstable-2018-04-03.drv': 1 dependencies couldn't be built
error: build of '/nix/store/k1wkgyqvf1ii7s1pjig7xp3lym6kf7f6-gobby-unstable-2018-04-03.drv' failed
```
