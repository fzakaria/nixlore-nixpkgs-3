From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vault: 0.10.4 -> 0.11.1
Date: Wed, 12 Sep 2018 19:51:18 +0000
Message-ID: <46580.c420775340@nixpkgs.nixlore.dev>
In-Reply-To: <46580@nixpkgs.nixlore.dev>
References: <46580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46580#issuecomment-420775340
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46580&attempt_id=3cf23d75-5327-4dbd-8522-271a5b2d0556)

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
make: *** [Makefile:34: dev] Error 1
builder for '/nix/store/bf09gyd373qg9ggxbb3r7l8550rz1k7w-vault-0.11.1.drv' failed with exit code 2
error: build of '/nix/store/bf09gyd373qg9ggxbb3r7l8550rz1k7w-vault-0.11.1.drv' failed
```
