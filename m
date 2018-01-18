From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gutenberg: init at 0.3.1
Date: Thu, 18 Jan 2018 16:09:19 +0000
Message-ID: <33975.r89837873@nixpkgs.nixlore.dev>
In-Reply-To: <33975@nixpkgs.nixlore.dev>
References: <33975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33975#pullrequestreview-89837873
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
   Compiling build_helper v0.1.0 (file:///private/tmp/nix-build-rustc-1.22.1.drv-0/rustc-1.22.1-src/src/build_helper)
   Compiling std v0.0.0 (file:///private/tmp/nix-build-rustc-1.22.1.drv-0/rustc-1.22.1-src/src/libstd)
   Compiling alloc_jemalloc v0.0.0 (file:///private/tmp/nix-build-rustc-1.22.1.drv-0/rustc-1.22.1-src/src/liballoc_jemalloc)
   Compiling compiler_builtins v0.0.0 (file:///private/tmp/nix-build-rustc-1.22.1.drv-0/rustc-1.22.1-src/src/rustc/compiler_builtins_shim)
   Compiling cmake v0.1.26
building of '/nix/store/4id92sy0wgjyl7lng5g8xpvjhqynk3n0-rustc-1.22.1.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/qni4hi0ndq8gmd3m49n9rv3qp3a54mib-cargo-0.23.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/mhh4kmd6rr46b4vs61bg7cr9sgn679jq-gutenberg-0.2.2-vendor.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/f8f4gr1swn68h11nqjxnli2l3h5x0ssm-gutenberg-0.2.2.drv': 3 dependencies couldn't be built
error: build of '/nix/store/f8f4gr1swn68h11nqjxnli2l3h5x0ssm-gutenberg-0.2.2.drv' failed
```
