From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.netcdf4: 1.4.1 -> 1.4.2
Date: Fri, 09 Nov 2018 06:23:00 +0000
Message-ID: <49988.c437262801@nixpkgs.nixlore.dev>
In-Reply-To: <49988@nixpkgs.nixlore.dev>
References: <49988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49988#issuecomment-437262801
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49988&attempt_id=d50c4558-40a4-4b56-ac94-f3d759984c6b)

Attempted: python36Packages.netcdf4

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/ncvr9f6n2xd5z7z0wyvfdq7mmhnxvch7-python3.6-netCDF4-1.4.2
shrinking /nix/store/ncvr9f6n2xd5z7z0wyvfdq7mmhnxvch7-python3.6-netCDF4-1.4.2/lib/python3.6/site-packages/netCDF4/_netCDF4.cpython-36m-x86_64-linux-gnu.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ncvr9f6n2xd5z7z0wyvfdq7mmhnxvch7-python3.6-netCDF4-1.4.2/lib  /nix/store/ncvr9f6n2xd5z7z0wyvfdq7mmhnxvch7-python3.6-netCDF4-1.4.2/bin
patching script interpreter paths in /nix/store/ncvr9f6n2xd5z7z0wyvfdq7mmhnxvch7-python3.6-netCDF4-1.4.2
checking for references to /build in /nix/store/ncvr9f6n2xd5z7z0wyvfdq7mmhnxvch7-python3.6-netCDF4-1.4.2...
wrapping `/nix/store/ncvr9f6n2xd5z7z0wyvfdq7mmhnxvch7-python3.6-netCDF4-1.4.2/bin/ncinfo'...
wrapping `/nix/store/ncvr9f6n2xd5z7z0wyvfdq7mmhnxvch7-python3.6-netCDF4-1.4.2/bin/nc3tonc4'...
wrapping `/nix/store/ncvr9f6n2xd5z7z0wyvfdq7mmhnxvch7-python3.6-netCDF4-1.4.2/bin/nc4tonc3'...
/nix/store/ncvr9f6n2xd5z7z0wyvfdq7mmhnxvch7-python3.6-netCDF4-1.4.2
```
