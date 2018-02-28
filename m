From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vault: 0.9.0 -> 0.9.4
Date: Wed, 28 Feb 2018 18:12:36 +0000
Message-ID: <36082.c369330652@nixpkgs.nixlore.dev>
In-Reply-To: <36082@nixpkgs.nixlore.dev>
References: <36082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36082#issuecomment-369330652
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36082&attempt_id=937a2a0e-9c45-4882-981b-a660c62dcc5a)

Partial log (click to expand)
```
==> Checking that build is using go version >= 1.10...
go generate
==> Removing old directory...
==> Building...
No valid platforms to build for. If you specified a value
for the 'os', 'arch', or 'osarch' flags, make sure you're
using a valid value.
make: *** [Makefile:28: dev] Error 1
builder for '/nix/store/wz1075cq38i2igmbzz00f3jcqz7x2gdy-vault-0.9.4.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/wz1075cq38i2igmbzz00f3jcqz7x2gdy-vault-0.9.4.drv' failed
```
