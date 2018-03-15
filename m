From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vault: 0.9.4 -> 0.9.5
Date: Thu, 15 Mar 2018 19:09:43 +0000
Message-ID: <37138.c373490236@nixpkgs.nixlore.dev>
In-Reply-To: <37138@nixpkgs.nixlore.dev>
References: <37138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37138#issuecomment-373490236
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37138&attempt_id=afe532ec-5730-45b0-b2fe-4eea39c26217)

Attempted: vault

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
builder for '/nix/store/8sis249jklwcsr9fa1yni9cibqglb14a-vault-0.9.5.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/8sis249jklwcsr9fa1yni9cibqglb14a-vault-0.9.5.drv' failed
```
