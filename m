From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.twm: 1.0.9 -> 1.0.10
Date: Wed, 21 Mar 2018 14:20:14 +0000
Message-ID: <37550.c374953314@nixpkgs.nixlore.dev>
In-Reply-To: <37550@nixpkgs.nixlore.dev>
References: <37550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37550#issuecomment-374953314
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37550&attempt_id=3d6221d9-4855-4d3c-b496-a036f09dcc10)

Attempted: xorg.twm

Partial log (click to expand)
```
cannot build derivation '/nix/store/3ma5rsvvvw39cijcbchlaj56fnc2gmq2-libxml2-2.9.7.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/4vp4344zrm8j2jcgh75q7cnrsi94k3jv-xcb-proto-1.12.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/xlr7jj72jj0kivyhg0v6rrian5pmfq09-libxslt-1.1.32.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/5lr04b24b41pyyn538gzdhg9lyg2vivk-libxcb-1.12.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/3mfivch3dzbxhiwqvpn59fq0q34qhb0f-libX11-1.6.5.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/ik7k5650v1xs5p0hkz1mpfdi3iml80g1-libXext-1.3.3.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/6rh7qw4m4rs24j949v38r0vcldh3zqc7-libXt-1.1.5.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/cf84qbs1q73znsdf616dxn4bkkl0kx00-libXmu-1.1.2.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/14y0xlsq8g8b18d64whjwrw631rn8vmg-twm-1.0.10.drv': 13 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/14y0xlsq8g8b18d64whjwrw631rn8vmg-twm-1.0.10.drv' failed
```
