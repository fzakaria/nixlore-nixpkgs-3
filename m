From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: fix aarch64 by disabling two doc tests
Date: Mon, 16 Apr 2018 12:35:56 +0000
Message-ID: <38999.c381584095@nixpkgs.nixlore.dev>
In-Reply-To: <38999@nixpkgs.nixlore.dev>
References: <38999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38999#issuecomment-381584095
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38999&attempt_id=92bd5aa9-d5c2-428a-911c-55b92ec8b717)

Attempted: rustc

Partial log (click to expand)
```
   Compiling syntax_pos v0.0.0 (file:///build/rustc-1.25.0-src/src/libsyntax_pos)
   Compiling rls-span v0.4.0
   Compiling rls-data v0.15.0
   Compiling rustc_errors v0.0.0 (file:///build/rustc-1.25.0-src/src/librustc_errors)
   Compiling backtrace v0.3.5
   Compiling rustc_const_math v0.0.0 (file:///build/rustc-1.25.0-src/src/librustc_const_math)
   Compiling proc_macro v0.0.0 (file:///build/rustc-1.25.0-src/src/libproc_macro)
   Compiling syntax_ext v0.0.0 (file:///build/rustc-1.25.0-src/src/libsyntax_ext)
building of '/nix/store/zk2h9j7sl1z8665wx8qvgfdcv7xkgaga-rustc-1.25.0.drv' timed out after 3600 seconds
[31;1merror:[0m build of '/nix/store/zk2h9j7sl1z8665wx8qvgfdcv7xkgaga-rustc-1.25.0.drv' failed
```
