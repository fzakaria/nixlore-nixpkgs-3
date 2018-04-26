From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darktable: 2.4.2 -> 2.4.3
Date: Thu, 26 Apr 2018 15:06:33 +0000
Message-ID: <39553.c384675069@nixpkgs.nixlore.dev>
In-Reply-To: <39553@nixpkgs.nixlore.dev>
References: <39553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39553#issuecomment-384675069
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39553&attempt_id=7176abbc-47a3-46db-97d7-4c6a3b1cfe1e)

Attempted: darktable

Partial log (click to expand)
```
   Compiling rustc_binaryen v0.0.0 (file:///build/rustc-1.25.0-src/src/librustc_binaryen)
   Compiling rustc_llvm v0.0.0 (file:///build/rustc-1.25.0-src/src/librustc_llvm)
building of '/nix/store/7z1kx6f9q94aq3876p65hqq73xvvs2bs-rustc-1.25.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/dhvv09cbs47bw6k9kdwlxg4czk4736xs-cargo-0.26.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/p14363m9a0jm6ay9dbjmf058hyk5pgsp-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/y0kcw89l6cjnx7whi2rak46vlp6ny1xc-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bqhs9rnfrvx4019fsd68mqldq6pfsrgz-icon-naming-utils-0.8.90.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/lk6jpvsfk6r42q16scmy2fhd3460nmhx-adwaita-icon-theme-3.28.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/ah3b6nxvdx1vzyx4cdm7gad1b62b5043-darktable-2.4.3.drv': 4 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/ah3b6nxvdx1vzyx4cdm7gad1b62b5043-darktable-2.4.3.drv' failed
```
