From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radiotray-ng: 0.2.1 -> 0.2.2
Date: Wed, 25 Apr 2018 14:54:26 +0000
Message-ID: <39484.c384316740@nixpkgs.nixlore.dev>
In-Reply-To: <39484@nixpkgs.nixlore.dev>
References: <39484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39484#issuecomment-384316740
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39484&attempt_id=1ef401ca-38a0-4b45-97d9-85534e267340)

Attempted: radiotray-ng

Partial log (click to expand)
```
   Compiling rustc_const_math v0.0.0 (file:///build/rustc-1.25.0-src/src/librustc_const_math)
   Compiling proc_macro v0.0.0 (file:///build/rustc-1.25.0-src/src/libproc_macro)
   Compiling syntax_ext v0.0.0 (file:///build/rustc-1.25.0-src/src/libsyntax_ext)
building of '/nix/store/7z1kx6f9q94aq3876p65hqq73xvvs2bs-rustc-1.25.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/sg55rf815i9j35d0l9v1amzp33fifb7x-cargo-0.26.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/f5x809wbl4gvfcnl5n6hc6qpzjk3f6hw-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/4jf89i8yvj3fvc0skdvsj1bmmjgw091n-gst-plugins-bad-1.14.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/mnn7ibfm7ivw5xfamcagr4ssg77274l3-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/iydcw5cqjpxwsq7icxqbsg3cyp5bcwq7-radiotray-ng-0.2.2.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/iydcw5cqjpxwsq7icxqbsg3cyp5bcwq7-radiotray-ng-0.2.2.drv' failed
```
