From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rustc: 1.21.0 -> 1.22.1
Date: Mon, 08 Jan 2018 23:26:50 +0000
Message-ID: <31982.r87372699@nixpkgs.nixlore.dev>
In-Reply-To: <31982@nixpkgs.nixlore.dev>
References: <31982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31982#pullrequestreview-87372699
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-linux

```
   Compiling rls-data v0.10.0
   Compiling rustc_llvm v0.0.0 (file:///tmp/nix-build-rustc-1.22.1.drv-0/rustc-1.22.1-src/src/librustc_llvm)
   Compiling syntax_pos v0.0.0 (file:///tmp/nix-build-rustc-1.22.1.drv-0/rustc-1.22.1-src/src/libsyntax_pos)
   Compiling flate2 v0.2.20
   Compiling rustc_errors v0.0.0 (file:///tmp/nix-build-rustc-1.22.1.drv-0/rustc-1.22.1-src/src/librustc_errors)
   Compiling rustc_const_math v0.0.0 (file:///tmp/nix-build-rustc-1.22.1.drv-0/rustc-1.22.1-src/src/librustc_const_math)
   Compiling proc_macro v0.0.0 (file:///tmp/nix-build-rustc-1.22.1.drv-0/rustc-1.22.1-src/src/libproc_macro)
   Compiling syntax_ext v0.0.0 (file:///tmp/nix-build-rustc-1.22.1.drv-0/rustc-1.22.1-src/src/libsyntax_ext)
building of ‘/nix/store/dak1ljnizgva82h1bwlfj3kmzp615zpp-rustc-1.22.1.drv’ timed out after 1800 seconds
error: build of ‘/nix/store/dak1ljnizgva82h1bwlfj3kmzp615zpp-rustc-1.22.1.drv’ failed
```
