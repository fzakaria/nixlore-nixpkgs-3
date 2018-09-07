From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.ncclient: refactor + init pythonPackages.selectors2
Date: Fri, 07 Sep 2018 15:32:27 +0000
Message-ID: <46186.c419477515@nixpkgs.nixlore.dev>
In-Reply-To: <46186@nixpkgs.nixlore.dev>
References: <46186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46186#issuecomment-419477515
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46186&attempt_id=bc74f2c3-71f5-4052-95b4-736a580192c2)

Attempted: python36Packages.selectors2, python27Packages.selectors2, python27Packages.ncclient

Partial log (click to expand)
```
Installing collected packages: ncclient
Successfully installed ncclient-0.6.2
/private/tmp/nix-build-python2.7-ncclient-0.6.2.drv-0/ncclient-0.6.2
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/g5raxwlb2knaq2jyp3wyqp6yybsdawaq-python2.7-ncclient-0.6.2/lib
patching script interpreter paths in /nix/store/g5raxwlb2knaq2jyp3wyqp6yybsdawaq-python2.7-ncclient-0.6.2
/nix/store/429z8zxh3chv0bcvbjk9sxs7xr3igpds-python3.6-selectors2-2.0.1
/nix/store/3yfpdl42666hdxcw4g57ksnbhdx9d3ba-python2.7-selectors2-2.0.1
/nix/store/g5raxwlb2knaq2jyp3wyqp6yybsdawaq-python2.7-ncclient-0.6.2
```
