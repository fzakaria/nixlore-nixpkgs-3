From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nnn: 1.7 -> 1.8
Date: Mon, 07 May 2018 08:35:13 +0000
Message-ID: <40083.c386997649@nixpkgs.nixlore.dev>
In-Reply-To: <40083@nixpkgs.nixlore.dev>
References: <40083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40083#issuecomment-386997649
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40083&attempt_id=60aa06d7-9f0f-4f1a-8b23-843d46a4a6dc)

Attempted: nnn

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ry70cgfhdagmk70n6wn6968mqg8h3js8-nnn-1.8
shrinking /nix/store/ry70cgfhdagmk70n6wn6968mqg8h3js8-nnn-1.8/bin/nnn
gzipping man pages under /nix/store/ry70cgfhdagmk70n6wn6968mqg8h3js8-nnn-1.8/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ry70cgfhdagmk70n6wn6968mqg8h3js8-nnn-1.8/bin
patching script interpreter paths in /nix/store/ry70cgfhdagmk70n6wn6968mqg8h3js8-nnn-1.8
/nix/store/ry70cgfhdagmk70n6wn6968mqg8h3js8-nnn-1.8/bin/nlay: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/ry70cgfhdagmk70n6wn6968mqg8h3js8-nnn-1.8...
/nix/store/ry70cgfhdagmk70n6wn6968mqg8h3js8-nnn-1.8
```
