From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metabase: 0.29.3 -> 0.30.0
Date: Fri, 17 Aug 2018 04:36:49 +0000
Message-ID: <45182.c413755150@nixpkgs.nixlore.dev>
In-Reply-To: <45182@nixpkgs.nixlore.dev>
References: <45182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45182#issuecomment-413755150
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45182&attempt_id=752fff84-fc87-43b1-abaa-18e69106a3e0)

Attempted: metabase

Partial log (click to expand)
```
building
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/y9dc12fa3wa1p9nq7rgjh2nxkxrlqbbg-metabase-0.30.0
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y9dc12fa3wa1p9nq7rgjh2nxkxrlqbbg-metabase-0.30.0/bin
patching script interpreter paths in /nix/store/y9dc12fa3wa1p9nq7rgjh2nxkxrlqbbg-metabase-0.30.0
checking for references to /build in /nix/store/y9dc12fa3wa1p9nq7rgjh2nxkxrlqbbg-metabase-0.30.0...
/nix/store/y9dc12fa3wa1p9nq7rgjh2nxkxrlqbbg-metabase-0.30.0
```
