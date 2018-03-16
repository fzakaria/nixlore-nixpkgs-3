From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] update tor browsers
Date: Fri, 16 Mar 2018 18:11:39 +0000
Message-ID: <37158.c373799664@nixpkgs.nixlore.dev>
In-Reply-To: <37158@nixpkgs.nixlore.dev>
References: <37158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37158#issuecomment-373799664
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37158&attempt_id=4625b3fb-d92e-48c9-892e-50acc06cf76b)

Attempted: firefoxPackages.tor-browser

Partial log (click to expand)
```
   Compiling rustc_const_eval v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_const_eval)
   Compiling rustc_resolve v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_resolve)
   Compiling rustc_trans_utils v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_trans_utils)
   Compiling rustc_mir v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_mir)
   Compiling rustc_passes v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_passes)
   Compiling rustc_lint v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_lint)
building of '/nix/store/6mm6pr840z429p4l9mk62gh7mr6khj3k-rustc-1.24.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/wsycxxpy4fin6rmfmx67n1b5pdzjww20-cargo-0.24.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3iwjyjd16s1f0bwxprk3gaqn0f6632pi-tor-browser-unwrapped-7.5.2.drv': 3 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/3iwjyjd16s1f0bwxprk3gaqn0f6632pi-tor-browser-unwrapped-7.5.2.drv' failed
```
