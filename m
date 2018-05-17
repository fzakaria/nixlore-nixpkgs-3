From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick7: 7.0.7-29 -> 7.0.7-32
Date: Thu, 17 May 2018 15:17:47 +0000
Message-ID: <40669.c389903698@nixpkgs.nixlore.dev>
In-Reply-To: <40669@nixpkgs.nixlore.dev>
References: <40669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40669#issuecomment-389903698
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40669&attempt_id=58f4b91e-ac73-4b9f-b03f-b5d66b9859e1)

Attempted: imagemagick7

Partial log (click to expand)
```
   Compiling syntax_pos v0.0.0 (file:///build/rustc-1.25.0-src/src/libsyntax_pos)
   Compiling rls-span v0.4.0
   Compiling rls-data v0.15.0
   Compiling rustc_errors v0.0.0 (file:///build/rustc-1.25.0-src/src/librustc_errors)
   Compiling backtrace v0.3.5
building of '/nix/store/4hr926a8lssn681j4wsp0ji4mnrznbgi-rustc-1.25.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/31aq3sgwplx6z3r7p77nybarfv14rclq-cargo-0.26.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/nwz2yc22ndlxz5p6jnxkk2hkgf4jyggx-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/3b29h2wmr40pq33mvrir4ibwkbhjh50z-imagemagick-7.0.7-32.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/3b29h2wmr40pq33mvrir4ibwkbhjh50z-imagemagick-7.0.7-32.drv' failed
```
