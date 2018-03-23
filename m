From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rawtherapee: 5.3 -> 5.4
Date: Fri, 23 Mar 2018 05:01:15 +0000
Message-ID: <37681.c375545785@nixpkgs.nixlore.dev>
In-Reply-To: <37681@nixpkgs.nixlore.dev>
References: <37681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37681#issuecomment-375545785
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37681&attempt_id=1a9f1d1b-41c5-408c-ad6f-33d9be7bd45c)

Attempted: rawtherapee

Partial log (click to expand)
```
   Compiling build_helper v0.1.0 (file:///build/rustc-1.24.0-src/src/build_helper)
   Compiling std v0.0.0 (file:///build/rustc-1.24.0-src/src/libstd)
   Compiling compiler_builtins v0.0.0 (file:///build/rustc-1.24.0-src/src/rustc/compiler_builtins_shim)
   Compiling alloc_jemalloc v0.0.0 (file:///build/rustc-1.24.0-src/src/liballoc_jemalloc)
building of '/nix/store/6mm6pr840z429p4l9mk62gh7mr6khj3k-rustc-1.24.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/4yxdvprqnypfv2mrbqi5khk8jw3f4c16-cargo-0.24.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/nri1bixs0iajlgrza265kvafyyhmfqn9-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/4i6jr724djc85rl17b2vp1mmr625964j-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/g0lwha1qc4pkbiicmpi4ci5vj5r34ni2-rawtherapee-5.4.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/g0lwha1qc4pkbiicmpi4ci5vj5r34ni2-rawtherapee-5.4.drv' failed
```
