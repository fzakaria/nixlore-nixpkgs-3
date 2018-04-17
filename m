From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pqiv: 2.10.2 -> 2.10.3
Date: Tue, 17 Apr 2018 04:26:40 +0000
Message-ID: <39039.c381835522@nixpkgs.nixlore.dev>
In-Reply-To: <39039@nixpkgs.nixlore.dev>
References: <39039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39039#issuecomment-381835522
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39039&attempt_id=93847bd3-fd3c-4548-9b0e-c9bc85197961)

Attempted: pqiv

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1a0aav46qsmi791vj57cn12hlzsra59l-pqiv-2.10.3
shrinking /nix/store/1a0aav46qsmi791vj57cn12hlzsra59l-pqiv-2.10.3/bin/pqiv
gzipping man pages under /nix/store/1a0aav46qsmi791vj57cn12hlzsra59l-pqiv-2.10.3/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1a0aav46qsmi791vj57cn12hlzsra59l-pqiv-2.10.3/bin
patching script interpreter paths in /nix/store/1a0aav46qsmi791vj57cn12hlzsra59l-pqiv-2.10.3
checking for references to /build in /nix/store/1a0aav46qsmi791vj57cn12hlzsra59l-pqiv-2.10.3...
/nix/store/1a0aav46qsmi791vj57cn12hlzsra59l-pqiv-2.10.3
```
