From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.netcdf4: 1.4.1 -> 1.4.2
Date: Fri, 09 Nov 2018 06:24:04 +0000
Message-ID: <49988.c437262978@nixpkgs.nixlore.dev>
In-Reply-To: <49988@nixpkgs.nixlore.dev>
References: <49988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49988#issuecomment-437262978
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49988&attempt_id=7d4b5264-01a6-4eb7-a710-5c9a9fe85913)

Attempted: python36Packages.netcdf4

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/r4dmlq9aas2cwalzgp0791jsi7kni1sz-python3.6-netCDF4-1.4.2
shrinking /nix/store/r4dmlq9aas2cwalzgp0791jsi7kni1sz-python3.6-netCDF4-1.4.2/lib/python3.6/site-packages/netCDF4/_netCDF4.cpython-36m-aarch64-linux-gnu.so
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r4dmlq9aas2cwalzgp0791jsi7kni1sz-python3.6-netCDF4-1.4.2/lib  /nix/store/r4dmlq9aas2cwalzgp0791jsi7kni1sz-python3.6-netCDF4-1.4.2/bin
patching script interpreter paths in /nix/store/r4dmlq9aas2cwalzgp0791jsi7kni1sz-python3.6-netCDF4-1.4.2
checking for references to /build in /nix/store/r4dmlq9aas2cwalzgp0791jsi7kni1sz-python3.6-netCDF4-1.4.2...
wrapping `/nix/store/r4dmlq9aas2cwalzgp0791jsi7kni1sz-python3.6-netCDF4-1.4.2/bin/ncinfo'...
wrapping `/nix/store/r4dmlq9aas2cwalzgp0791jsi7kni1sz-python3.6-netCDF4-1.4.2/bin/nc4tonc3'...
wrapping `/nix/store/r4dmlq9aas2cwalzgp0791jsi7kni1sz-python3.6-netCDF4-1.4.2/bin/nc3tonc4'...
/nix/store/r4dmlq9aas2cwalzgp0791jsi7kni1sz-python3.6-netCDF4-1.4.2
```
