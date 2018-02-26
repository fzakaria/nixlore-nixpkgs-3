From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] double-conversion: 2.0.1 -> 3.0.0
Date: Mon, 26 Feb 2018 04:20:07 +0000
Message-ID: <35612.c368386212@nixpkgs.nixlore.dev>
In-Reply-To: <35612@nixpkgs.nixlore.dev>
References: <35612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35612#issuecomment-368386212
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35612&attempt_id=35c9c38e-780a-4d82-be3a-48a18b124724)

Partial log (click to expand)
```
building '/nix/store/002xrhky5rkza0qka87x5zd42hpa6x1n-double-conversion-3.0.0.drv'...
unpacking sources
unpacking source archive /nix/store/dz3ix01z4byr2009v89m6yx3s4f9rsc3-source
source root is source
patching sources
configuring
fixing cmake files...
mkdir: cannot create directory 'build': File exists
builder for '/nix/store/002xrhky5rkza0qka87x5zd42hpa6x1n-double-conversion-3.0.0.drv' failed with exit code 1
error: build of '/nix/store/002xrhky5rkza0qka87x5zd42hpa6x1n-double-conversion-3.0.0.drv' failed
```
