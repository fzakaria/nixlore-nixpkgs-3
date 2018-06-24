From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slurm: 17.11.5 -> 17.11.7, pyslurm: 20180427 -> 20180604
Date: Sun, 24 Jun 2018 22:31:34 +0000
Message-ID: <42536.c399792970@nixpkgs.nixlore.dev>
In-Reply-To: <42536@nixpkgs.nixlore.dev>
References: <42536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42536#issuecomment-399792970
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42536&attempt_id=0e770453-d2fe-430c-946c-db229fc67555)

Attempted: slurm

Partial log (click to expand)
```
gzipping man pages under /nix/store/mh9pkscw7lpxhw0wxjj8ncxln11grra3-slurm-17.11.7/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mh9pkscw7lpxhw0wxjj8ncxln11grra3-slurm-17.11.7/lib  /nix/store/mh9pkscw7lpxhw0wxjj8ncxln11grra3-slurm-17.11.7/bin  /nix/store/mh9pkscw7lpxhw0wxjj8ncxln11grra3-slurm-17.11.7/sbin
patching script interpreter paths in /nix/store/mh9pkscw7lpxhw0wxjj8ncxln11grra3-slurm-17.11.7
checking for references to /build in /nix/store/mh9pkscw7lpxhw0wxjj8ncxln11grra3-slurm-17.11.7...
moving /nix/store/mh9pkscw7lpxhw0wxjj8ncxln11grra3-slurm-17.11.7/sbin/* to /nix/store/mh9pkscw7lpxhw0wxjj8ncxln11grra3-slurm-17.11.7/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/g2pgqw6prnrvdhyamjqlppx2h9sl2277-slurm-17.11.7-dev
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/g2pgqw6prnrvdhyamjqlppx2h9sl2277-slurm-17.11.7-dev
checking for references to /build in /nix/store/g2pgqw6prnrvdhyamjqlppx2h9sl2277-slurm-17.11.7-dev...
```
