From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lynis: 2.6.9 -> 2.7.0
Date: Sat, 10 Nov 2018 13:34:46 +0000
Message-ID: <50045.c437584186@nixpkgs.nixlore.dev>
In-Reply-To: <50045@nixpkgs.nixlore.dev>
References: <50045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50045#issuecomment-437584186
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50045&attempt_id=01f5dc8c-eb16-4385-a9fb-91f5eed37c96)

Attempted: lynis

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pdy2mm3d49gkn8m59i4d5xzawl2psns2-lynis-2.7.0
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pdy2mm3d49gkn8m59i4d5xzawl2psns2-lynis-2.7.0/bin
patching script interpreter paths in /nix/store/pdy2mm3d49gkn8m59i4d5xzawl2psns2-lynis-2.7.0
/nix/store/pdy2mm3d49gkn8m59i4d5xzawl2psns2-lynis-2.7.0/bin/.lynis-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/pdy2mm3d49gkn8m59i4d5xzawl2psns2-lynis-2.7.0...
/nix/store/pdy2mm3d49gkn8m59i4d5xzawl2psns2-lynis-2.7.0
```
