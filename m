From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: enable parallel building
Date: Sun, 09 Sep 2018 00:07:49 +0000
Message-ID: <46406.c419681215@nixpkgs.nixlore.dev>
In-Reply-To: <46406@nixpkgs.nixlore.dev>
References: <46406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46406#issuecomment-419681215
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46406&attempt_id=59921427-46e0-440a-bf60-c4cc9f75929f)

Attempted: rustc

Partial log (click to expand)
```
   Compiling rustc_mir v0.0.0 (file:///build/rustc-1.27.0-src/src/librustc_mir)
   Compiling rustc_typeck v0.0.0 (file:///build/rustc-1.27.0-src/src/librustc_typeck)
   Compiling rustc_traits v0.0.0 (file:///build/rustc-1.27.0-src/src/librustc_traits)
   Compiling rustc_allocator v0.0.0 (file:///build/rustc-1.27.0-src/src/librustc_allocator)
   Compiling rustc_resolve v0.0.0 (file:///build/rustc-1.27.0-src/src/librustc_resolve)
   Compiling rustc_save_analysis v0.0.0 (file:///build/rustc-1.27.0-src/src/librustc_save_analysis)
   Compiling rustc_privacy v0.0.0 (file:///build/rustc-1.27.0-src/src/librustc_privacy)
   Compiling rustc_plugin v0.0.0 (file:///build/rustc-1.27.0-src/src/librustc_plugin)
building of '/nix/store/31iqgzrqi9jdnkp60zynym7q91l68grm-rustc-1.27.0.drv' timed out after 1800 seconds
error: build of '/nix/store/31iqgzrqi9jdnkp60zynym7q91l68grm-rustc-1.27.0.drv' failed
```
