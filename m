From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vocal: 2.2.0 -> 2.3.0
Date: Wed, 07 Nov 2018 12:24:31 +0000
Message-ID: <49772.c436606436@nixpkgs.nixlore.dev>
In-Reply-To: <49772@nixpkgs.nixlore.dev>
References: <49772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49772#issuecomment-436606436
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49772&attempt_id=6fa884d5-812a-426a-ae1c-2154a03f3752)

Attempted: vocal

Partial log (click to expand)
```
glibPreFixupPhase
hicolorPreFixupPhase
post-installation fixup
Wrapping program /nix/store/k97fkza2p4cmskhgkfbwsfsxd76fv0mc-vocal-2.3.0/bin/com.github.needle-and-thread.vocal
shrinking RPATHs of ELF executables and libraries in /nix/store/k97fkza2p4cmskhgkfbwsfsxd76fv0mc-vocal-2.3.0
shrinking /nix/store/k97fkza2p4cmskhgkfbwsfsxd76fv0mc-vocal-2.3.0/bin/.com.github.needle-and-thread.vocal-wrapped
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k97fkza2p4cmskhgkfbwsfsxd76fv0mc-vocal-2.3.0/bin
patching script interpreter paths in /nix/store/k97fkza2p4cmskhgkfbwsfsxd76fv0mc-vocal-2.3.0
checking for references to /build in /nix/store/k97fkza2p4cmskhgkfbwsfsxd76fv0mc-vocal-2.3.0...
```
