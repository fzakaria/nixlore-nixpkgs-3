From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick7: 7.0.7-32 -> 7.0.7-35
Date: Sat, 26 May 2018 22:08:34 +0000
Message-ID: <41116.c392291131@nixpkgs.nixlore.dev>
In-Reply-To: <41116@nixpkgs.nixlore.dev>
References: <41116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41116#issuecomment-392291131
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41116&attempt_id=9f70ab63-e5e3-4f47-b83a-9d8df3117f51)

Attempted: imagemagick7

Partial log (click to expand)
```
   Compiling rls-span v0.4.0
   Compiling flate2 v1.0.1
   Compiling rls-data v0.15.0
   Compiling syntax_pos v0.0.0 (file:///private/tmp/nix-build-rustc-1.25.0.drv-0/rustc-1.25.0-src/src/libsyntax_pos)
   Compiling rustc_errors v0.0.0 (file:///private/tmp/nix-build-rustc-1.25.0.drv-0/rustc-1.25.0-src/src/librustc_errors)
building of '/nix/store/dvfcr5b362ymixjjc4xcyvv7j877f89z-rustc-1.25.0.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/kn2f0scghqixqhh1zdkd6arl9wmyx0h5-cargo-0.26.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3slf13rvnv87wj10wb3wa2wrxgh2n594-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/gcfs18q9adjc1vylnjj0ajqxppmca7zm-imagemagick-7.0.7-35.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/gcfs18q9adjc1vylnjj0ajqxppmca7zm-imagemagick-7.0.7-35.drv' failed
```
