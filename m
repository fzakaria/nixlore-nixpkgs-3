From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asymptote: 2.44 -> 2.46
Date: Thu, 09 Aug 2018 05:31:10 +0000
Message-ID: <44806.c411641499@nixpkgs.nixlore.dev>
In-Reply-To: <44806@nixpkgs.nixlore.dev>
References: <44806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44806#issuecomment-411641499
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44806&attempt_id=ce781424-686d-40b9-a666-409f33ba13eb)

Attempted: asymptote

Partial log (click to expand)
```
   Compiling rustc_errors v0.0.0 (file:///build/rustc-1.27.0-src/src/librustc_errors)
   Compiling backtrace v0.3.6
   Compiling proc_macro v0.0.0 (file:///build/rustc-1.27.0-src/src/libproc_macro)
   Compiling syntax_ext v0.0.0 (file:///build/rustc-1.27.0-src/src/libsyntax_ext)
building of '/nix/store/nzxz2hn6ssvanp1v6ayprfbprlvx1sf3-rustc-1.27.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/746np0zvbhpa2sr6vkkkpnwsgb9dxdga-cargo-1.27.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/q28r339dz25l1mmw8rfbkz1ldcczwzmj-librsvg-2.42.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/vmkir0mpf92hc9gbxcgcnpc9zpglz56q-imagemagick-6.9.9-34.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/gbgz3p82iq7lpygmrsj4d5zid97qscn4-asymptote-2.46.drv': 2 dependencies couldn't be built
error: build of '/nix/store/gbgz3p82iq7lpygmrsj4d5zid97qscn4-asymptote-2.46.drv' failed
```
