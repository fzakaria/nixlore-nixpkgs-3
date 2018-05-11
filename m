From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtmanager: add missing virt-install runtime dependencies
Date: Fri, 11 May 2018 22:07:12 +0000
Message-ID: <40380.c388497671@nixpkgs.nixlore.dev>
In-Reply-To: <40380@nixpkgs.nixlore.dev>
References: <40380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40380#issuecomment-388497671
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40380&attempt_id=cdc8b90c-0d07-4f24-a44f-95b681f9d2cf)

Attempted: virtmanager

Partial log (click to expand)
```
test [run-pass] run-pass/wf-bound-region-in-object-type.rs ... ok
test [run-pass] run-pass/where-clause-bounds-inconsistency.rs ... ok
building of '/nix/store/p5lc7m572zh0bxyn3yzyq1i285db5q6m-rustc-1.25.0.drv' timed out after 4000 seconds
cannot build derivation '/nix/store/5z491rwbhvkhvzqd05y8386ivrgdwhw3-cargo-0.26.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/47hnj48iky24gln4kaz783y017pvxj0d-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/c2gkx7n4i96k1pwi631kmiam9vqig627-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/licp5248pmycz535d0y1ijvg5az8fj06-icon-naming-utils-0.8.90.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hl53ysdvc5pzlqmf5cp0rnwlp2agbkyk-adwaita-icon-theme-3.28.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/vmanazvxhyizjcavg0riqm7w4y5zrqif-virt-manager-1.5.1.drv': 2 dependencies couldn't be built
error: build of '/nix/store/vmanazvxhyizjcavg0riqm7w4y5zrqif-virt-manager-1.5.1.drv' failed
```
