From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.xarray: 0.10.9 -> 0.11.0
Date: Sun, 18 Nov 2018 12:15:41 +0000
Message-ID: <50581.c439688461@nixpkgs.nixlore.dev>
In-Reply-To: <50581@nixpkgs.nixlore.dev>
References: <50581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50581#issuecomment-439688461
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50581&attempt_id=6cec1cf1-5d96-4450-b929-6bc1fdd07764)

Attempted: python27Packages.xarray, python36Packages.xarray

Partial log (click to expand)
```
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/2wdalsrjqbxww9l95rqms1nzfq6gm2qk-python2.7-xarray-0.11.0/lib
patching script interpreter paths in /nix/store/2wdalsrjqbxww9l95rqms1nzfq6gm2qk-python2.7-xarray-0.11.0
Successfully installed xarray-0.11.0
/private/tmp/nix-build-python3.6-xarray-0.11.0.drv-0/xarray-0.11.0
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/znwywy4c7p4bmzjm60vpnp0yz0v31bii-python3.6-xarray-0.11.0/lib
patching script interpreter paths in /nix/store/znwywy4c7p4bmzjm60vpnp0yz0v31bii-python3.6-xarray-0.11.0
```
