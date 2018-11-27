From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustup: 1.13.0 -> 1.15.0
Date: Tue, 27 Nov 2018 19:58:53 +0000
Message-ID: <51136.c442195964@nixpkgs.nixlore.dev>
In-Reply-To: <51136@nixpkgs.nixlore.dev>
References: <51136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51136#issuecomment-442195964
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51136&attempt_id=cd19d17a-6f5f-440c-846e-5bb42e52b7ba)

Attempted: rustup

Partial log (click to expand)
```
installing
post-installation fixup
strip is /nix/store/mvpvjar6m4jpjcz48715w2pax53djv6g-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/wfls14zzr9b64m9rlg6k9y55v1lnrknn-cargo-vendor-normalise/bin
patching script interpreter paths in /nix/store/wfls14zzr9b64m9rlg6k9y55v1lnrknn-cargo-vendor-normalise
wrapping `/nix/store/wfls14zzr9b64m9rlg6k9y55v1lnrknn-cargo-vendor-normalise/bin/cargo-vendor-normalise'...
running install tests
cannot build derivation '/nix/store/5m0m4qyrx8l50h4srp6x1q0y7w14rci5-rustup-1.15.0-vendor.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/73r22lld07r6bb1943razsyf7vqlx3nb-rustup-1.15.0.drv': 2 dependencies couldn't be built
error: build of '/nix/store/73r22lld07r6bb1943razsyf7vqlx3nb-rustup-1.15.0.drv' failed
```
