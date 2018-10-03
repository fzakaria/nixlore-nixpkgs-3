From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fossil: 2.6 -> 2.7
Date: Wed, 03 Oct 2018 20:55:36 +0000
Message-ID: <47805.c426799368@nixpkgs.nixlore.dev>
In-Reply-To: <47805@nixpkgs.nixlore.dev>
References: <47805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47805#issuecomment-426799368
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47805&attempt_id=7b5b84d5-e176-440f-b10f-a27e2b9bd673)

Attempted: fossil

Partial log (click to expand)
```
mkdir -p /nix/store/6lpycwbxai0fkaih9gl1kz5902fsz4vi-fossil-2.7/bin
cp fossil /nix/store/6lpycwbxai0fkaih9gl1kz5902fsz4vi-fossil-2.7/bin
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6lpycwbxai0fkaih9gl1kz5902fsz4vi-fossil-2.7
shrinking /nix/store/6lpycwbxai0fkaih9gl1kz5902fsz4vi-fossil-2.7/bin/fossil
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6lpycwbxai0fkaih9gl1kz5902fsz4vi-fossil-2.7/bin
patching script interpreter paths in /nix/store/6lpycwbxai0fkaih9gl1kz5902fsz4vi-fossil-2.7
checking for references to /build in /nix/store/6lpycwbxai0fkaih9gl1kz5902fsz4vi-fossil-2.7...
/nix/store/6lpycwbxai0fkaih9gl1kz5902fsz4vi-fossil-2.7
```
