From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openafs_1_8: Init at 1.8.0 (was: openafs: 1.6.22.3 -> 1.8.0)
Date: Wed, 13 Jun 2018 16:37:41 +0000
Message-ID: <41889.c397004676@nixpkgs.nixlore.dev>
In-Reply-To: <41889@nixpkgs.nixlore.dev>
References: <41889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41889#issuecomment-397004676
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41889&attempt_id=cce10f23-0f90-4c60-9198-154cf701ca66)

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
builder for '/nix/store/qfndd5zfy580gnnczq9np3xv7zh0hdqn-openafs-1.8.0-4.14.49.drv' failed with exit code 1
error: build of '/nix/store/qfndd5zfy580gnnczq9np3xv7zh0hdqn-openafs-1.8.0-4.14.49.drv' failed
```
