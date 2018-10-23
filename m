From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim: 8.1.0450 -> 8.1.0490
Date: Tue, 23 Oct 2018 16:13:34 +0000
Message-ID: <48880.c432314342@nixpkgs.nixlore.dev>
In-Reply-To: <48880@nixpkgs.nixlore.dev>
References: <48880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48880#issuecomment-432314342
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48880&attempt_id=d1c989bb-474e-46fe-9dc2-6573a3efa773)

Attempted: vim

Partial log (click to expand)
```
cannot build derivation '/nix/store/y6wzj7cdsw99v560y6bydd5bl51i2jwj-apple-framework-CoreVideo.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/f389sxkmf9ikfpd3vgpmxs9hi5mvx31n-apple-framework-Foundation.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/j9aax41s75dp4chd86a0cnmg5fc6bih4-apple-framework-QuartzCore.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/gl2vp67wjnnbxyiz1mbsjyzgf8y96pr3-apple-framework-Carbon.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/q1wnn80h1hamjyz12lg55zp2sg8xfzmn-apple-framework-AudioUnit.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/4dp3aiirr0cnkn1p80m079iv1jhkg2ym-apple-framework-AudioToolbox.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/y3ry39k7b67dgirbi72dl2j6y8b1d1wc-apple-framework-AppKit.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/78400j3fwhqfhdmnz5j40azckqac4p88-apple-framework-Cocoa.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/pgrcf2v7di8kzzmmvgapjgp2ppfbcmsd-vim-8.1.0490.drv': 8 dependencies couldn't be built
error: build of '/nix/store/pgrcf2v7di8kzzmmvgapjgp2ppfbcmsd-vim-8.1.0490.drv' failed
```
