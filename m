From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vault: 0.9.5 -> 0.10.3
Date: Wed, 11 Jul 2018 16:56:22 +0000
Message-ID: <43355.c404239822@nixpkgs.nixlore.dev>
In-Reply-To: <43355@nixpkgs.nixlore.dev>
References: <43355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43355#issuecomment-404239822
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43355&attempt_id=8d035d3e-e748-45b1-825a-e72b9560348a)

Attempted: vault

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
builder for '/nix/store/i4df8z7l23ndr0s33jbwm2s7918bnjzh-vault-0.10.3.drv' failed with exit code 2
error: build of '/nix/store/i4df8z7l23ndr0s33jbwm2s7918bnjzh-vault-0.10.3.drv' failed
```
