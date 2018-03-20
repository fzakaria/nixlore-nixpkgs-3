From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheHttpd: 2.4.29 -> 2.4.32
Date: Tue, 20 Mar 2018 06:25:41 +0000
Message-ID: <37406.c374489578@nixpkgs.nixlore.dev>
In-Reply-To: <37406@nixpkgs.nixlore.dev>
References: <37406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37406#issuecomment-374489578
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37406&attempt_id=8fb5a03d-393d-4860-8cd0-588096d857e9)

Attempted: apacheHttpd

Partial log (click to expand)
```
cannot build derivation '/nix/store/bqgzpll3bb6bixcwaysa69nilidzv3jk-apple-framework-CoreGraphics.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/1hf6v3m3b11h16hah565knhs51nb4x49-apple-framework-CoreServices.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/3gb80cmzsdqf570zdny3dwgw61k087vx-apple-framework-CoreText.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/ik6iapz43kzn6phfjmk0m7mkgks95816-apple-framework-ImageIO.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/q9hx85z61f6jazqab2d68wn243dl002m-apple-framework-ApplicationServices.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/0s82jc87ram76pcmpwmsphr984vi7ipj-libuv-1.19.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/57mplk5zh3ljzmcmnx2wd6z8jil0vcjh-cmake-3.10.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/01i93bhvsjgr72jfpzj2ljy4rmkzp0rm-brotli-1.0.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5lp0n094k9m0z7b9x1n43dpfp2s6kska-apache-httpd-2.4.32.drv': 2 dependencies couldn't be built
error: build of '/nix/store/5lp0n094k9m0z7b9x1n43dpfp2s6kska-apache-httpd-2.4.32.drv' failed
```
