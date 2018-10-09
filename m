From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vault: 0.11.1 -> 0.11.2
Date: Tue, 09 Oct 2018 19:36:23 +0000
Message-ID: <47933.c428322666@nixpkgs.nixlore.dev>
In-Reply-To: <47933@nixpkgs.nixlore.dev>
References: <47933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47933#issuecomment-428322666
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47933&attempt_id=8236bd09-a860-4927-8ae7-450da9f905da)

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
builder for '/nix/store/cc56r56h9nc1786wrw29lsdxx923jbbj-vault-0.11.2.drv' failed with exit code 2
error: build of '/nix/store/cc56r56h9nc1786wrw29lsdxx923jbbj-vault-0.11.2.drv' failed
```
