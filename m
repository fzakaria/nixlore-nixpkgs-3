From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imlib2: 1.4.10 -> 1.5.0
Date: Fri, 09 Mar 2018 03:32:03 +0000
Message-ID: <36598.c371702941@nixpkgs.nixlore.dev>
In-Reply-To: <36598@nixpkgs.nixlore.dev>
References: <36598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36598#issuecomment-371702941
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36598&attempt_id=420c936a-921d-44f9-b98e-3aa93e2d7169)

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/06vz429sysxq6g6bxanzc5p336p1lhaw-imlib2-1.5.0/lib
patching script interpreter paths in /nix/store/06vz429sysxq6g6bxanzc5p336p1lhaw-imlib2-1.5.0
checking for references to /build in /nix/store/06vz429sysxq6g6bxanzc5p336p1lhaw-imlib2-1.5.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/1k6kv05xk5zis868nxra503lfh81fznn-imlib2-1.5.0-dev
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/1k6kv05xk5zis868nxra503lfh81fznn-imlib2-1.5.0-dev/lib  /nix/store/1k6kv05xk5zis868nxra503lfh81fznn-imlib2-1.5.0-dev/bin
patching script interpreter paths in /nix/store/1k6kv05xk5zis868nxra503lfh81fznn-imlib2-1.5.0-dev
/nix/store/1k6kv05xk5zis868nxra503lfh81fznn-imlib2-1.5.0-dev/bin/imlib2-config: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/1k6kv05xk5zis868nxra503lfh81fznn-imlib2-1.5.0-dev...
/nix/store/97zvdhzww6f13a4cf1hqykv8r82871c4-imlib2-1.5.0-bin
```
