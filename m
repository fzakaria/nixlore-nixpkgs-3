From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.xarray: 0.10.9 -> 0.11.0
Date: Sun, 18 Nov 2018 12:17:55 +0000
Message-ID: <50581.c439688589@nixpkgs.nixlore.dev>
In-Reply-To: <50581@nixpkgs.nixlore.dev>
References: <50581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50581#issuecomment-439688589
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50581&attempt_id=0e34dc5a-3cd9-4c2d-8e78-56a51ea83f82)

Attempted: python36Packages.xarray

Partial log (click to expand)
```
Requirement already satisfied: pytz>=2011k in /nix/store/9hns3297dvdf7yxg5fp7xk8pyyk4fxbc-python3.6-pytz-2018.5/lib/python3.6/site-packages (from pandas>=0.19.2->xarray==0.11.0) (2018.5)
Requirement already satisfied: six>=1.5 in /nix/store/3amg4b41sqz4vjfqyzsbrm8gmqr6skj0-python3.6-six-1.11.0/lib/python3.6/site-packages (from python-dateutil>=2.5.0->pandas>=0.19.2->xarray==0.11.0) (1.11.0)
Installing collected packages: xarray
Successfully installed xarray-0.11.0
/private/tmp/nix-build-python3.6-xarray-0.11.0.drv-0/xarray-0.11.0
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/znwywy4c7p4bmzjm60vpnp0yz0v31bii-python3.6-xarray-0.11.0/lib
patching script interpreter paths in /nix/store/znwywy4c7p4bmzjm60vpnp0yz0v31bii-python3.6-xarray-0.11.0
/nix/store/znwywy4c7p4bmzjm60vpnp0yz0v31bii-python3.6-xarray-0.11.0
```
