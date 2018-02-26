From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm_4: fix cosmetic issue in help output
Date: Mon, 26 Feb 2018 15:26:41 +0000
Message-ID: <35674.c368539553@nixpkgs.nixlore.dev>
In-Reply-To: <35674@nixpkgs.nixlore.dev>
References: <35674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35674#issuecomment-368539553
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35674&attempt_id=aad0b7e5-66b5-459c-ab81-40419763044c)

Partial log (click to expand)
```
cannot build derivation '/nix/store/ssd50j6flj2l6x8wqwcd8v07fyl3y8ig-apple-framework-CoreGraphics.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/kf8sxh3b142vrfsgn82scwbrzmw4779m-apple-framework-CoreServices.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/lvw4l3z4f3lhh8wq92mlw405rbyzbvk9-apple-framework-CoreText.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/h7s6ing9gngqdzxm9wss1ak1bk6lagrc-apple-framework-ImageIO.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/6s418llxxmp7fpsnpla0qmx11jnmwfmi-apple-framework-ApplicationServices.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/vyj5pyhrxb95x9145zp52xb73iknkg85-libuv-1.19.1.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/aa5821mjbv1i7plpjyqij1rsjz24aqp4-cmake-3.10.2.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/f50znqp9dhhgapkrn1n0yqb58mcm64an-libc++abi-4.0.1.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/sc2h8v9lbpidf82q4sgav3b53jxwbm1w-llvm-4.0.1.drv': 9 dependencies couldn't be built
error: build of '/nix/store/sc2h8v9lbpidf82q4sgav3b53jxwbm1w-llvm-4.0.1.drv' failed
```
