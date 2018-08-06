From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpich2: cleanup derivation, rename to mpich
Date: Mon, 06 Aug 2018 14:49:21 +0000
Message-ID: <44555.c410734436@nixpkgs.nixlore.dev>
In-Reply-To: <44555@nixpkgs.nixlore.dev>
References: <44555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44555#issuecomment-410734436
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44555&attempt_id=ef9fefa1-14d6-4049-a6c1-3745e4b55216)

Attempted: mpich

Partial log (click to expand)
```
shrinking /nix/store/l3n8ylswxvwf0221k736k8kzmwkfxpr0-mpich-3.2.1/bin/hydra_pmi_proxy
shrinking /nix/store/l3n8ylswxvwf0221k736k8kzmwkfxpr0-mpich-3.2.1/bin/mpichversion
shrinking /nix/store/l3n8ylswxvwf0221k736k8kzmwkfxpr0-mpich-3.2.1/bin/mpiexec.hydra
shrinking /nix/store/l3n8ylswxvwf0221k736k8kzmwkfxpr0-mpich-3.2.1/bin/mpivars
gzipping man pages under /nix/store/l3n8ylswxvwf0221k736k8kzmwkfxpr0-mpich-3.2.1/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/l3n8ylswxvwf0221k736k8kzmwkfxpr0-mpich-3.2.1/lib  /nix/store/l3n8ylswxvwf0221k736k8kzmwkfxpr0-mpich-3.2.1/bin
patching script interpreter paths in /nix/store/l3n8ylswxvwf0221k736k8kzmwkfxpr0-mpich-3.2.1
checking for references to /build in /nix/store/l3n8ylswxvwf0221k736k8kzmwkfxpr0-mpich-3.2.1...
/nix/store/l3n8ylswxvwf0221k736k8kzmwkfxpr0-mpich-3.2.1
```
