From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purple-hangouts: 2017-10-08 -> 2018-03-28
Date: Thu, 12 Apr 2018 11:11:05 +0000
Message-ID: <38819.c380768209@nixpkgs.nixlore.dev>
In-Reply-To: <38819@nixpkgs.nixlore.dev>
References: <38819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38819#issuecomment-380768209
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38819&attempt_id=a791dad6-0545-4509-9076-5ba90411c82f)

Attempted: purple-hangouts

Partial log (click to expand)
```
   Compiling rustc_binaryen v0.0.0 (file:///build/rustc-1.25.0-src/src/librustc_binaryen)
   Compiling rustc_llvm v0.0.0 (file:///build/rustc-1.25.0-src/src/librustc_llvm)
building of '/nix/store/2cckfzwyxm9jfkx2an9xyx7f790kmvy7-rustc-1.25.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/fikg89s4phgsdy6n3rj5fbkgbfyry5nm-cargo-0.26.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/sz7cph7sv8iv7kmyb5036imnkk8qlmmv-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/mxwik724sh3dxmy1y9vncfm7mkdg2wdr-gst-plugins-bad-1.14.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/z0p3h5k8vkaf72vij10cvdvf2pzlpwbg-farstream-0.2.8.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/xb9z23d8mv7mld2m0ypgvvx1pr7cjs8b-pidgin-2.12.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/6lw8bfm82xiff606r7q8pyf7x58iabbf-purple-hangouts-hg-2018-03-28.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/6lw8bfm82xiff606r7q8pyf7x58iabbf-purple-hangouts-hg-2018-03-28.drv' failed
```
