From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init bulletml and rrootage
Date: Tue, 08 May 2018 07:39:58 +0000
Message-ID: <35482.c387313830@nixpkgs.nixlore.dev>
In-Reply-To: <35482@nixpkgs.nixlore.dev>
References: <35482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35482#issuecomment-387313830
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35482&attempt_id=34780544-d9c0-486e-a6db-ab439a8ce888)

Attempted: bulletml, rrootage

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gmz311f195x0dnvzk9xhcrj7h7wivfz7-rrootage-0.23a
shrinking /nix/store/gmz311f195x0dnvzk9xhcrj7h7wivfz7-rrootage-0.23a/bin/rrootage
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gmz311f195x0dnvzk9xhcrj7h7wivfz7-rrootage-0.23a/bin
patching script interpreter paths in /nix/store/gmz311f195x0dnvzk9xhcrj7h7wivfz7-rrootage-0.23a
checking for references to /build in /nix/store/gmz311f195x0dnvzk9xhcrj7h7wivfz7-rrootage-0.23a...
/nix/store/5sgd5m5fp2zv3p0bipnqzgmzld1wl4il-bulletml-0.0.6
/nix/store/gmz311f195x0dnvzk9xhcrj7h7wivfz7-rrootage-0.23a
```
