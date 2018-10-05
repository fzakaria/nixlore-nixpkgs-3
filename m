From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vault: 0.11.1 -> 0.11.2
Date: Fri, 05 Oct 2018 21:33:36 +0000
Message-ID: <47933.c427505070@nixpkgs.nixlore.dev>
In-Reply-To: <47933@nixpkgs.nixlore.dev>
References: <47933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47933#issuecomment-427505070
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47933&attempt_id=6b43d762-2ce2-4358-abd4-144404275db3)

Attempted: vault

Partial log (click to expand)
```
==> Checking that build is using go version >= 1.10...
==> Using go version 1.11...
==> Removing old directory...
==> Building...
No valid platforms to build for. If you specified a value
for the 'os', 'arch', or 'osarch' flags, make sure you're
using a valid value.
make: *** [Makefile:34: dev] Error 1
builder for '/nix/store/g0xkf1a2c3iq1f7rrhfy6s44njcfmqbi-vault-0.11.2.drv' failed with exit code 2
error: build of '/nix/store/g0xkf1a2c3iq1f7rrhfy6s44njcfmqbi-vault-0.11.2.drv' failed
```
