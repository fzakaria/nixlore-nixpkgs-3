From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add versions to packages missing it
Date: Fri, 25 May 2018 10:36:24 +0000
Message-ID: <41009.c392013375@nixpkgs.nixlore.dev>
In-Reply-To: <41009@nixpkgs.nixlore.dev>
References: <41009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41009#issuecomment-392013375
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41009&attempt_id=4718ec25-af41-4402-93fa-5e92ce56e248)

Attempted: gimp, okteta

The following builds were skipped because they don't evaluate on aarch64-linux: atlassian-cli, renoise, simgrid, yuicompressor

Partial log (click to expand)
```
   Compiling rustc_binaryen v0.0.0 (file:///build/rustc-1.25.0-src/src/librustc_binaryen)
   Compiling rustc_llvm v0.0.0 (file:///build/rustc-1.25.0-src/src/librustc_llvm)
building of '/nix/store/cyf5smwl1jwwcfma7pa4bl8s5hxya0q6-rustc-1.25.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/i2sfms2lcqhxbb2jmia0ivxbkvzam5wq-cargo-0.26.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wm7mgn2imk728g2ydqyqf3i987q5l0xs-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/rlkxn3h1q7x4was90j879flj5lzppasx-gegl-0.4.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7liq5z5pibv747qiyl6xjk05yzy0dyh4-imagemagick-6.9.9-34.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/b9i5f4w6n16pbziv1w34dy9hb7cx9k4m-libwmf-0.2.8.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/gshp2xawnskf51yav1vqsimi7fhhjqg2-gimp-2.10.2.drv': 3 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/gshp2xawnskf51yav1vqsimi7fhhjqg2-gimp-2.10.2.drv' failed
```
