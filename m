From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.8.2 -> 0.9.0
Date: Wed, 25 Apr 2018 22:30:57 +0000
Message-ID: <39489.c384454347@nixpkgs.nixlore.dev>
In-Reply-To: <39489@nixpkgs.nixlore.dev>
References: <39489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39489#issuecomment-384454347
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39489&attempt_id=8d6f252f-0031-4fdb-bb99-dc933ead5f06)

Attempted: kitty

Partial log (click to expand)
```
   Compiling rustc_allocator v0.0.0 (file:///build/rustc-1.25.0-src/src/librustc_allocator)
   Compiling rustc_resolve v0.0.0 (file:///build/rustc-1.25.0-src/src/librustc_resolve)
   Compiling rustc_const_eval v0.0.0 (file:///build/rustc-1.25.0-src/src/librustc_const_eval)
   Compiling rustc_typeck v0.0.0 (file:///build/rustc-1.25.0-src/src/librustc_typeck)
building of '/nix/store/7z1kx6f9q94aq3876p65hqq73xvvs2bs-rustc-1.25.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/dhvv09cbs47bw6k9kdwlxg4czk4736xs-cargo-0.26.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/p14363m9a0jm6ay9dbjmf058hyk5pgsp-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/502ddiji235kxnw83sp6jvm0drg7qxqn-imagemagick-6.9.9-34.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/q4a99356g4xdql6qss7j8bj68qyywf1x-kitty-0.9.0.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/q4a99356g4xdql6qss7j8bj68qyywf1x-kitty-0.9.0.drv' failed
```
