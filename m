From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blockhash: 0.3 -> 0.3.1
Date: Thu, 09 Aug 2018 04:31:05 +0000
Message-ID: <44802.c411633211@nixpkgs.nixlore.dev>
In-Reply-To: <44802@nixpkgs.nixlore.dev>
References: <44802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44802#issuecomment-411633211
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44802&attempt_id=0e5e2743-e947-4486-a733-d5876bc8141d)

Attempted: blockhash

Partial log (click to expand)
```
   Compiling rls-span v0.4.0
   Compiling rls-data v0.15.0
   Compiling rustc_errors v0.0.0 (file:///build/rustc-1.27.0-src/src/librustc_errors)
   Compiling backtrace v0.3.6
building of '/nix/store/nzxz2hn6ssvanp1v6ayprfbprlvx1sf3-rustc-1.27.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/746np0zvbhpa2sr6vkkkpnwsgb9dxdga-cargo-1.27.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/q28r339dz25l1mmw8rfbkz1ldcczwzmj-librsvg-2.42.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/vmkir0mpf92hc9gbxcgcnpc9zpglz56q-imagemagick-6.9.9-34.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/j1wckaqqxgkk1zgvdia1brjxax0rdl1j-blockhash-0.3.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/j1wckaqqxgkk1zgvdia1brjxax0rdl1j-blockhash-0.3.1.drv' failed
```
