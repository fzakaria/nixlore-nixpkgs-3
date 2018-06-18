From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openafs_1_8: Init at 1.8.0 (was: openafs: 1.6.22.3 -> 1.8.0)
Date: Mon, 18 Jun 2018 19:39:29 +0000
Message-ID: <41889.c398170963@nixpkgs.nixlore.dev>
In-Reply-To: <41889@nixpkgs.nixlore.dev>
References: <41889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41889#issuecomment-398170963
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41889&attempt_id=1b7d0ed3-d983-43c4-974d-abbb7dc6d09a)

Attempted: linuxPackages.openafs

Partial log (click to expand)
```
checking for ranlib... (cached) ranlib
checking for bison... bison -y
checking if lex is flex... yes
checking whether byte order is known at compile time... yes
checking whether byte ordering is bigendian... no
checking whether printf understands the %z length modifier... yes
checking your OS... linux
checking your AFS sysname... configure: error: An AFS sysname is required
builder for '/nix/store/y4v8vky78iynmd7wphdhhx4rgw60m1qv-openafs-1.8.0-4.14.50.drv' failed with exit code 1
error: build of '/nix/store/y4v8vky78iynmd7wphdhhx4rgw60m1qv-openafs-1.8.0-4.14.50.drv' failed
```
