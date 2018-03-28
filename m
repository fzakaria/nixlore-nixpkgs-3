From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peek: 1.2.2 -> 1.3.0
Date: Wed, 28 Mar 2018 11:21:49 +0000
Message-ID: <37977.c376852078@nixpkgs.nixlore.dev>
In-Reply-To: <37977@nixpkgs.nixlore.dev>
References: <37977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37977#issuecomment-376852078
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37977&attempt_id=4f366fb3-e193-4e61-a564-e67bdb0c72c7)

Attempted: peek

Partial log (click to expand)
```
   Compiling backtrace v0.3.4
   Compiling rustc_const_math v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_const_math)
   Compiling proc_macro v0.0.0 (file:///build/rustc-1.24.0-src/src/libproc_macro)
   Compiling syntax_ext v0.0.0 (file:///build/rustc-1.24.0-src/src/libsyntax_ext)
building of '/nix/store/hbh7hc1fmhgrf854fw2adjxzfq4dlvjx-rustc-1.24.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/141qh0sk0wj978wq7p03k61lzgaay8rd-cargo-0.24.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/pgqs1hs22yjrj6i2wqzcmk9sbz35rx1d-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/f2vxqfkhjikz95k9zmirpflx6kyfqgjf-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bblhhjqzha1crzlb9g60gxifgqbsqbcd-peek-1.3.0.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/bblhhjqzha1crzlb9g60gxifgqbsqbcd-peek-1.3.0.drv' failed
```
