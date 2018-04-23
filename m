From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: Restrict `find` to files
Date: Mon, 23 Apr 2018 20:57:44 +0000
Message-ID: <34968.c383720441@nixpkgs.nixlore.dev>
In-Reply-To: <34968@nixpkgs.nixlore.dev>
References: <34968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34968#issuecomment-383720441
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34968&attempt_id=9ae16858-64c9-427e-a61f-9d19704a0571)

Attempted: fd

Partial log (click to expand)
```
   Compiling rls-data v0.15.0
   Compiling rustc_errors v0.0.0 (file:///build/rustc-1.25.0-src/src/librustc_errors)
   Compiling backtrace v0.3.5
   Compiling proc_macro v0.0.0 (file:///build/rustc-1.25.0-src/src/libproc_macro)
   Compiling rustc_const_math v0.0.0 (file:///build/rustc-1.25.0-src/src/librustc_const_math)
   Compiling syntax_ext v0.0.0 (file:///build/rustc-1.25.0-src/src/libsyntax_ext)
building of '/nix/store/k1fz2wzg10ibqhmazs078sdz977ijz3i-rustc-1.25.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/wf7yfmkwdwhw6sdamfjzimcv3lna0j5c-cargo-0.26.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/091p0b9dg1gd01dwxxn98y5y700d9zxc-fd-7.0.0.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/091p0b9dg1gd01dwxxn98y5y700d9zxc-fd-7.0.0.drv' failed
```
