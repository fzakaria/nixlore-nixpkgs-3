From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: 1.26.2 -> 1.27.0
Date: Thu, 21 Jun 2018 23:39:15 +0000
Message-ID: <42348.c399276173@nixpkgs.nixlore.dev>
In-Reply-To: <42348@nixpkgs.nixlore.dev>
References: <42348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42348#issuecomment-399276173
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42348&attempt_id=a160f1dc-5769-418b-b486-795af4bc1d54)

Attempted: rustc

Partial log (click to expand)
```
   Compiling syntax_pos v0.0.0 (file:///build/rustc-1.27.0-src/src/libsyntax_pos)
   Compiling arena v0.0.0 (file:///build/rustc-1.27.0-src/src/libarena)
   Compiling rls-span v0.4.0
   Compiling rls-data v0.15.0
   Compiling rustc_errors v0.0.0 (file:///build/rustc-1.27.0-src/src/librustc_errors)
   Compiling backtrace v0.3.6
   Compiling proc_macro v0.0.0 (file:///build/rustc-1.27.0-src/src/libproc_macro)
   Compiling syntax_ext v0.0.0 (file:///build/rustc-1.27.0-src/src/libsyntax_ext)
building of '/nix/store/84aibn4kyds9av1y64xjdcyzvisna7pl-rustc-1.27.0.drv' timed out after 3600 seconds
error: build of '/nix/store/84aibn4kyds9av1y64xjdcyzvisna7pl-rustc-1.27.0.drv' failed
```
