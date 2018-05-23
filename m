From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pan: 0.144 -> 0.145
Date: Wed, 23 May 2018 04:36:02 +0000
Message-ID: <40963.c391217582@nixpkgs.nixlore.dev>
In-Reply-To: <40963@nixpkgs.nixlore.dev>
References: <40963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40963#issuecomment-391217582
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40963&attempt_id=36f9fb2a-a92a-4216-ba60-3547654ac196)

Attempted: pan

Partial log (click to expand)
```
make[1]: Leaving directory '/build/pan-0.145/po'
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/h6lmicihmnpwy86j9ii48b09f6r2dxbd-pan-0.145
shrinking /nix/store/h6lmicihmnpwy86j9ii48b09f6r2dxbd-pan-0.145/bin/.pan-wrapped
gzipping man pages under /nix/store/h6lmicihmnpwy86j9ii48b09f6r2dxbd-pan-0.145/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h6lmicihmnpwy86j9ii48b09f6r2dxbd-pan-0.145/bin
patching script interpreter paths in /nix/store/h6lmicihmnpwy86j9ii48b09f6r2dxbd-pan-0.145
checking for references to /build in /nix/store/h6lmicihmnpwy86j9ii48b09f6r2dxbd-pan-0.145...
```
