From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cairo: 1.15.14 -> 1.16.0
Date: Sun, 21 Oct 2018 16:09:31 +0000
Message-ID: <48734.c431681439@nixpkgs.nixlore.dev>
In-Reply-To: <48734@nixpkgs.nixlore.dev>
References: <48734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48734#issuecomment-431681439
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48734&attempt_id=ce44369c-d6af-4c2f-845f-39128d7a8d59)

Attempted: cairo

Partial log (click to expand)
```
cannot build derivation '/nix/store/j40hyf1jam1kdshq1mhsdpg1qfnjch0n-apple-framework-CoreServices.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/qhmig78bn7wprrzksmn8ww9cbny06x3m-apple-framework-CoreText.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/br8g0nl315hkb3sqvb4j6764y30a32hc-apple-framework-ImageIO.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/5j03kzbc8b4c8w688gb3h6dbb2lw32xs-apple-framework-ApplicationServices.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/y6wzj7cdsw99v560y6bydd5bl51i2jwj-apple-framework-CoreVideo.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/f389sxkmf9ikfpd3vgpmxs9hi5mvx31n-apple-framework-Foundation.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/j9aax41s75dp4chd86a0cnmg5fc6bih4-apple-framework-QuartzCore.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/gl2vp67wjnnbxyiz1mbsjyzgf8y96pr3-apple-framework-Carbon.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/zdzd92y9qgw2h50dnn08pjamcvyqjlja-cairo-1.16.0.drv': 21 dependencies couldn't be built
error: build of '/nix/store/zdzd92y9qgw2h50dnn08pjamcvyqjlja-cairo-1.16.0.drv' failed
```
