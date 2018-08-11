From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vault: 0.10.3 -> 0.10.4
Date: Sat, 11 Aug 2018 13:24:53 +0000
Message-ID: <44898.c412274868@nixpkgs.nixlore.dev>
In-Reply-To: <44898@nixpkgs.nixlore.dev>
References: <44898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44898#issuecomment-412274868
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44898&attempt_id=b7a6b237-7989-47ca-9d94-0d273527d5a3)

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
builder for '/nix/store/8n1pri0sg4669z06ai73lpv168ns1pv1-vault-0.10.4.drv' failed with exit code 2
error: build of '/nix/store/8n1pri0sg4669z06ai73lpv168ns1pv1-vault-0.10.4.drv' failed
```
