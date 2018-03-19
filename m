From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: 0.1.1 -> 0.2.0
Date: Mon, 19 Mar 2018 19:30:54 +0000
Message-ID: <37352.c374339895@nixpkgs.nixlore.dev>
In-Reply-To: <37352@nixpkgs.nixlore.dev>
References: <37352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37352#issuecomment-374339895
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37352&attempt_id=6714dd31-73bf-49ff-8a29-8374561e1690)

Attempted: zig

Partial log (click to expand)
```
cannot build derivation '/nix/store/3gb80cmzsdqf570zdny3dwgw61k087vx-apple-framework-CoreText.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/ik6iapz43kzn6phfjmk0m7mkgks95816-apple-framework-ImageIO.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/q9hx85z61f6jazqab2d68wn243dl002m-apple-framework-ApplicationServices.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/0s82jc87ram76pcmpwmsphr984vi7ipj-libuv-1.19.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/57mplk5zh3ljzmcmnx2wd6z8jil0vcjh-cmake-3.10.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/8p37sgyv0kdys52rz4sdc17fhf3nqsw5-libc++abi-6.0.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/kwpssdvp1xfpm6b6w3m982vribj1gfz2-llvm-6.0.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/6clgfc6n1ppip71g93djddasjq8lmidc-clang-6.0.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/fs995yfwbfpsfjphcwfi3qp13d63py5b-zig-0.2.0.drv': 3 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/fs995yfwbfpsfjphcwfi3qp13d63py5b-zig-0.2.0.drv' failed
```
