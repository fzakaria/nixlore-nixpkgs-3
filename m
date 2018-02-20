From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpodder: 3.10.0 -> 3.10.1
Date: Tue, 20 Feb 2018 12:19:37 +0000
Message-ID: <35215.c366960359@nixpkgs.nixlore.dev>
In-Reply-To: <35215@nixpkgs.nixlore.dev>
References: <35215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35215#issuecomment-366960359
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35215&attempt_id=654d3a2e-c25d-4b0b-bff2-94ca258e0bad)

Partial log (click to expand)
```
   Compiling flate2 v1.0.1
   Compiling syntax_pos v0.0.0 (file:///tmp/nix-build-rustc-1.24.0.drv-0/rustc-1.24.0-src/src/libsyntax_pos)
building of ‘/nix/store/dil6afzbzg706hn0i7drv8hsi82ad1z3-rustc-1.24.0.drv’ timed out after 3600 seconds
cannot build derivation ‘/nix/store/if8q6nyiqp1n4jn1kk73lhxm843kphh6-cargo-0.24.0.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/m9q3fyv6ziqk3lwsihfx8z9yqn50al68-librsvg-2.42.2.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/0p3r7mh667gmxl97j8rz2h84bfij7bd5-hook.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/ydcxlqfpk14r06cqk1c5iwik0swnwj72-icon-naming-utils-0.8.90.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/s3qw4z5wwqya74qhxc0gyihhqsx39166-adwaita-icon-theme-3.26.1.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/inqs7khqps2rhywc9qal5m0kbgs18smy-gpodder-3.10.1.drv’: 2 dependencies couldn't be built
error: build of ‘/nix/store/inqs7khqps2rhywc9qal5m0kbgs18smy-gpodder-3.10.1.drv’ failed
```
