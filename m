From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] virtmanager: 1.4.3 -> 1.5.0, cleanup dependencies
Date: Tue, 20 Feb 2018 13:19:53 +0000
Message-ID: <35151.c366974873@nixpkgs.nixlore.dev>
In-Reply-To: <35151@nixpkgs.nixlore.dev>
References: <35151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35151#issuecomment-366974873
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35151&attempt_id=4152eceb-7d14-4bc2-af18-663811689c13)

Partial log (click to expand)
```
   Compiling rustc_llvm v0.0.0 (file:///tmp/nix-build-rustc-1.24.0.drv-0/rustc-1.24.0-src/src/librustc_llvm)
   Compiling flate2 v1.0.1
building of ‘/nix/store/dil6afzbzg706hn0i7drv8hsi82ad1z3-rustc-1.24.0.drv’ timed out after 3600 seconds
cannot build derivation ‘/nix/store/if8q6nyiqp1n4jn1kk73lhxm843kphh6-cargo-0.24.0.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/m9q3fyv6ziqk3lwsihfx8z9yqn50al68-librsvg-2.42.2.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/0p3r7mh667gmxl97j8rz2h84bfij7bd5-hook.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/ydcxlqfpk14r06cqk1c5iwik0swnwj72-icon-naming-utils-0.8.90.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/s3qw4z5wwqya74qhxc0gyihhqsx39166-adwaita-icon-theme-3.26.1.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/vggdgbgfi3p1ia3q5mr1dxz2i2c2m71y-virt-manager-1.5.0.drv’: 2 dependencies couldn't be built
error: build of ‘/nix/store/vggdgbgfi3p1ia3q5mr1dxz2i2c2m71y-virt-manager-1.5.0.drv’ failed
```
