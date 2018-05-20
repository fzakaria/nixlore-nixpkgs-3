From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metabase: 0.29.2 -> 0.29.3
Date: Sun, 20 May 2018 23:46:08 +0000
Message-ID: <40848.c390522016@nixpkgs.nixlore.dev>
In-Reply-To: <40848@nixpkgs.nixlore.dev>
References: <40848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40848#issuecomment-390522016
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40848&attempt_id=5dcdf6c8-749e-4b9d-8a74-87530924c11f)

Attempted: metabase

Partial log (click to expand)
```
building
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/b7bpmc5h45cq2afcmrrsw2w60im3420w-metabase-0.29.3
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/b7bpmc5h45cq2afcmrrsw2w60im3420w-metabase-0.29.3/bin
patching script interpreter paths in /nix/store/b7bpmc5h45cq2afcmrrsw2w60im3420w-metabase-0.29.3
checking for references to /build in /nix/store/b7bpmc5h45cq2afcmrrsw2w60im3420w-metabase-0.29.3...
/nix/store/b7bpmc5h45cq2afcmrrsw2w60im3420w-metabase-0.29.3
```
