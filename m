From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Carnix: 0.8 -> 0.9
Date: Tue, 27 Nov 2018 15:47:15 +0000
Message-ID: <50923.c442107390@nixpkgs.nixlore.dev>
In-Reply-To: <50923@nixpkgs.nixlore.dev>
References: <50923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50923#issuecomment-442107390
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50923&attempt_id=2428765c-e9a0-476c-bb28-3ed221c67d17)

Attempted: carnix, cargo-vendor

Partial log (click to expand)
```

warning: redundant linker flag specified for library `z`

installing
post-installation fixup
strip is /nix/store/mvpvjar6m4jpjcz48715w2pax53djv6g-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/vapjx5gqffkkynl0kf3xml10d9qq9nfg-rust_cargo-vendor-0.1.13/lib  /nix/store/vapjx5gqffkkynl0kf3xml10d9qq9nfg-rust_cargo-vendor-0.1.13/bin
patching script interpreter paths in /nix/store/vapjx5gqffkkynl0kf3xml10d9qq9nfg-rust_cargo-vendor-0.1.13
/nix/store/ic0r1dvbva8ljja0frdn982m35dm6vs0-rust_carnix-0.9.1
/nix/store/vapjx5gqffkkynl0kf3xml10d9qq9nfg-rust_cargo-vendor-0.1.13
```
