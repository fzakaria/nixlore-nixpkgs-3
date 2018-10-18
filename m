From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libssh: 0.7.6 -> 0.8.4
Date: Thu, 18 Oct 2018 13:53:26 +0000
Message-ID: <48660.c431017325@nixpkgs.nixlore.dev>
In-Reply-To: <48660@nixpkgs.nixlore.dev>
References: <48660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48660#issuecomment-431017325
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48660&attempt_id=ff75cfac-421a-4d69-9041-8963d8bf1b2d)

Attempted: libssh

Partial log (click to expand)
```
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/c72n90f0qb32fmwy58c2bg1c6b9lihgq-libssh-0.8.4/lib
patching script interpreter paths in /nix/store/c72n90f0qb32fmwy58c2bg1c6b9lihgq-libssh-0.8.4
checking for references to /build in /nix/store/c72n90f0qb32fmwy58c2bg1c6b9lihgq-libssh-0.8.4...
shrinking RPATHs of ELF executables and libraries in /nix/store/db69ancchrrzbah5zz9avq4jgfzqgpfh-libssh-0.8.4-dev
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/db69ancchrrzbah5zz9avq4jgfzqgpfh-libssh-0.8.4-dev/lib
patching script interpreter paths in /nix/store/db69ancchrrzbah5zz9avq4jgfzqgpfh-libssh-0.8.4-dev
checking for references to /build in /nix/store/db69ancchrrzbah5zz9avq4jgfzqgpfh-libssh-0.8.4-dev...
/nix/store/c72n90f0qb32fmwy58c2bg1c6b9lihgq-libssh-0.8.4
```
