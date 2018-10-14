From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pvlib: 0.5.2 -> 0.6.0
Date: Sun, 14 Oct 2018 07:54:16 +0000
Message-ID: <47671.c429604615@nixpkgs.nixlore.dev>
In-Reply-To: <47671@nixpkgs.nixlore.dev>
References: <47671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47671#issuecomment-429604615
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47671&attempt_id=9c128629-91a9-422a-9d3b-8153016d6a8c)

Attempted: python3.pkgs.pvlib

Partial log (click to expand)
```
Requirement already satisfied: numpy>=1.10.1 in /nix/store/i7syjwkl25xigkw1lq4b14zw1snsrs6q-python3.6-numpy-1.15.1/lib/python3.6/site-packages (from pvlib==0.6.0) (1.15.1)
Requirement already satisfied: python-dateutil>=2.5.0 in /nix/store/5csxzmc0i90hcazm0nswz82g296v0pv6-python3.6-python-dateutil-2.7.3/lib/python3.6/site-packages (from pandas>=0.14.0->pvlib==0.6.0) (2.7.3)
Installing collected packages: pvlib
Successfully installed pvlib-0.6.0
/private/tmp/nix-build-python3.6-pvlib-0.6.0.drv-0/pvlib-0.6.0
post-installation fixup
strip is /nix/store/53nysl8bqwxihwzs1pgwka20nf8mbvlp-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/kagghqp9f09n8iz9i62v0dwf4dgiixnb-python3.6-pvlib-0.6.0/lib
patching script interpreter paths in /nix/store/kagghqp9f09n8iz9i62v0dwf4dgiixnb-python3.6-pvlib-0.6.0
/nix/store/kagghqp9f09n8iz9i62v0dwf4dgiixnb-python3.6-pvlib-0.6.0
```
