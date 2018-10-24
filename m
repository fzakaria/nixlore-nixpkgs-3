From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 18.2.2 -> 18.2.3
Date: Wed, 24 Oct 2018 13:25:52 +0000
Message-ID: <48733.c432654932@nixpkgs.nixlore.dev>
In-Reply-To: <48733@nixpkgs.nixlore.dev>
References: <48733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48733#issuecomment-432654932
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48733&attempt_id=70183619-b957-4296-890b-899f0b5b3692)

Attempted: mesa

Partial log (click to expand)
```
cannot build derivation '/nix/store/5j03kzbc8b4c8w688gb3h6dbb2lw32xs-apple-framework-ApplicationServices.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/z82fakrjd3j760i0sz33dyh91mf46wix-python2.7-pytest-3.7.4.drv': 19 dependencies couldn't be built
cannot build derivation '/nix/store/y6wzj7cdsw99v560y6bydd5bl51i2jwj-apple-framework-CoreVideo.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/f389sxkmf9ikfpd3vgpmxs9hi5mvx31n-apple-framework-Foundation.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/yvyn1lds84d45670zvp7pfkgb2qsfvks-python2.7-Mako-1.0.7.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/j9aax41s75dp4chd86a0cnmg5fc6bih4-apple-framework-QuartzCore.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/gl2vp67wjnnbxyiz1mbsjyzgf8y96pr3-apple-framework-Carbon.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/y8hqfa07mxnaafck1vqqhgh03jbnbh0x-apple-lib-Xplugin.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/izg7x461s7cmnjcv81xw1ni3cpi2zxh3-mesa-noglu-18.2.3.drv': 33 dependencies couldn't be built
error: build of '/nix/store/izg7x461s7cmnjcv81xw1ni3cpi2zxh3-mesa-noglu-18.2.3.drv' failed
```
