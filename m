From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sherpa: 2.2.4 -> 2.2.5
Date: Wed, 18 Apr 2018 20:17:47 +0000
Message-ID: <39119.c382515560@nixpkgs.nixlore.dev>
In-Reply-To: <39119@nixpkgs.nixlore.dev>
References: <39119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39119#issuecomment-382515560
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39119&attempt_id=9a503dfa-7c36-448b-ad8a-ac8e22b9693b)

Attempted: sherpa

Partial log (click to expand)
```
   Compiling flate2 v1.0.1
   Compiling syntax_pos v0.0.0 (file:///private/tmp/nix-build-rustc-1.25.0.drv-0/rustc-1.25.0-src/src/libsyntax_pos)
   Compiling rustc_errors v0.0.0 (file:///private/tmp/nix-build-rustc-1.25.0.drv-0/rustc-1.25.0-src/src/librustc_errors)
building of '/nix/store/0xbchrdwp5is09d5pbg1pnx9j1hwlqfb-rustc-1.25.0.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/5nblg8dg0j4idrhsjy5grsz3w8racy3b-cargo-0.26.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hf0h4yscfl5q23gm5yrb9mc89v17gk6d-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/2i5cnyl6ijm6gdd3idngjad7bxwi8h4g-imagemagick-6.9.9-34.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hi8305hm3i36f32sgnpmsjq81gs6j78k-rivet-2.6.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/b00brqdyzrigcgnfj94xfs377g78ph86-sherpa-2.2.5.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/b00brqdyzrigcgnfj94xfs377g78ph86-sherpa-2.2.5.drv' failed
```
