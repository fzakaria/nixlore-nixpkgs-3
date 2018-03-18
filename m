From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mercurial: 4.5 -> 4.5.2
Date: Sun, 18 Mar 2018 15:29:23 +0000
Message-ID: <37219.c374008265@nixpkgs.nixlore.dev>
In-Reply-To: <37219@nixpkgs.nixlore.dev>
References: <37219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37219#issuecomment-374008265
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37219&attempt_id=0e477c65-b73d-4db7-8df5-8343effd74a7)

Attempted: mercurial

Partial log (click to expand)
```
cannot build derivation '/nix/store/3gb80cmzsdqf570zdny3dwgw61k087vx-apple-framework-CoreText.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/ik6iapz43kzn6phfjmk0m7mkgks95816-apple-framework-ImageIO.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/ja2sxplnh656s04s401jl6c4vbkd456p-python2.7-mock-2.0.0.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/zkzqgq4fnfby7vay3nad82y345mnp3bd-python2.7-pytest-3.4.1.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/q9hx85z61f6jazqab2d68wn243dl002m-apple-framework-ApplicationServices.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/4kmijx3js7im32vybl7fmw2a4qjs3np5-python2.7-geventhttpclient-1.3.1.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/db7fzczrqc915v3c0ri5vjsm640ccdjc-python2.7-dulwich-0.18.6.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/q9vkbvkcv1yw0rzsfika6mi6jkxlgpkq-python2.7-hg-git-0.8.11.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/izxf9d83gm1vnssdwg0myl71b2q9ibfs-mercurial-4.5.2.drv': 7 dependencies couldn't be built
error: build of '/nix/store/izxf9d83gm1vnssdwg0myl71b2q9ibfs-mercurial-4.5.2.drv' failed
```
