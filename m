From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keyutils: 1.5.10 -> 1.6
Date: Mon, 19 Nov 2018 13:45:50 +0000
Message-ID: <50723.c439897531@nixpkgs.nixlore.dev>
In-Reply-To: <50723@nixpkgs.nixlore.dev>
References: <50723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50723#issuecomment-439897531
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50723&attempt_id=bc499070-7129-43c9-be04-301a530de225)

Attempted: keyutils

Partial log (click to expand)
```
strip is /nix/store/1jprj383qnzd50vn8qq3a0id6a08a9fi-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/321y9f9blxakg17sfncpan064kv7nxvf-keyutils-1.6-lib/lib
patching script interpreter paths in /nix/store/321y9f9blxakg17sfncpan064kv7nxvf-keyutils-1.6-lib
checking for references to /build/ in /nix/store/321y9f9blxakg17sfncpan064kv7nxvf-keyutils-1.6-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/77yzf27xz1canlk5dw5qd4aal8hp9q4i-keyutils-1.6-dev
strip is /nix/store/1jprj383qnzd50vn8qq3a0id6a08a9fi-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/77yzf27xz1canlk5dw5qd4aal8hp9q4i-keyutils-1.6-dev/lib
patching script interpreter paths in /nix/store/77yzf27xz1canlk5dw5qd4aal8hp9q4i-keyutils-1.6-dev
checking for references to /build/ in /nix/store/77yzf27xz1canlk5dw5qd4aal8hp9q4i-keyutils-1.6-dev...
/nix/store/p00sqa202hcqa3whi7sgpnbq7yzspdfw-keyutils-1.6
```
