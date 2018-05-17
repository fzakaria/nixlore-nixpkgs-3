From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enlightenment: add xkeyboard-config dependency
Date: Thu, 17 May 2018 18:35:50 +0000
Message-ID: <40690.c389966257@nixpkgs.nixlore.dev>
In-Reply-To: <40690@nixpkgs.nixlore.dev>
References: <40690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40690#issuecomment-389966257
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40690&attempt_id=6caff2bf-b154-4d00-ba55-f916319c6c5f)

Attempted: enlightenment.enlightenment

Partial log (click to expand)
```
   Compiling build_helper v0.1.0 (file:///build/rustc-1.25.0-src/src/build_helper)
   Compiling std v0.0.0 (file:///build/rustc-1.25.0-src/src/libstd)
   Compiling compiler_builtins v0.0.0 (file:///build/rustc-1.25.0-src/src/rustc/compiler_builtins_shim)
   Compiling alloc_jemalloc v0.0.0 (file:///build/rustc-1.25.0-src/src/liballoc_jemalloc)
building of '/nix/store/4hr926a8lssn681j4wsp0ji4mnrznbgi-rustc-1.25.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/31aq3sgwplx6z3r7p77nybarfv14rclq-cargo-0.26.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/nwz2yc22ndlxz5p6jnxkk2hkgf4jyggx-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/9bbqp3ijw9yhvd0ai4awwkk1ssp8wjwn-efl-1.20.7.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ags7wjfjv36n5ylbg0id0rrs358dmm45-enlightenment-0.22.3.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/ags7wjfjv36n5ylbg0id0rrs358dmm45-enlightenment-0.22.3.drv' failed
```
