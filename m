From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Vault: 0.9.4 -> 0.9.5, fix test
Date: Wed, 07 Mar 2018 23:17:36 +0000
Message-ID: <36458.c371320487@nixpkgs.nixlore.dev>
In-Reply-To: <36458@nixpkgs.nixlore.dev>
References: <36458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36458#issuecomment-371320487
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36458&attempt_id=0fffe694-7333-4649-ad1a-3cc4c5889629)

Partial log (click to expand)
```
==> Checking that build is using go version >= 1.9...
go generate
==> Removing old directory...
==> Building...
No valid platforms to build for. If you specified a value
for the 'os', 'arch', or 'osarch' flags, make sure you're
using a valid value.
make: *** [Makefile:28: dev] Error 1
builder for '/nix/store/zskf2xz0lr39gzydfsp07z1w9p1gy8yg-vault-0.9.5.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/zskf2xz0lr39gzydfsp07z1w9p1gy8yg-vault-0.9.5.drv' failed
```
