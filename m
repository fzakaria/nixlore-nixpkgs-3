From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] update tor browsers
Date: Fri, 16 Mar 2018 04:58:07 +0000
Message-ID: <37158.c373603714@nixpkgs.nixlore.dev>
In-Reply-To: <37158@nixpkgs.nixlore.dev>
References: <37158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37158#issuecomment-373603714
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37158&attempt_id=d0f44e9c-8361-4f4f-ae55-05dc83829b10)

Attempted: firefoxPackages.tor-browser, nss

Partial log (click to expand)
```
   Compiling rustc_trans_utils v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_trans_utils)
   Compiling rustc_const_eval v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_const_eval)
   Compiling rustc_resolve v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_resolve)
   Compiling rustc_mir v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_mir)
   Compiling rustc_lint v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_lint)
   Compiling rustc_passes v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_passes)
building of '/nix/store/6mm6pr840z429p4l9mk62gh7mr6khj3k-rustc-1.24.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/wsycxxpy4fin6rmfmx67n1b5pdzjww20-cargo-0.24.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3iwjyjd16s1f0bwxprk3gaqn0f6632pi-tor-browser-unwrapped-7.5.2.drv': 3 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/3iwjyjd16s1f0bwxprk3gaqn0f6632pi-tor-browser-unwrapped-7.5.2.drv', '/nix/store/7bnw7sxnrj8qz7p214d9j1rlf4bl0wf5-nss-3.35.drv' failed
```
