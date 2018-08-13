From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] checksec: switch to binutils-unwrapped
Date: Mon, 13 Aug 2018 21:30:36 +0000
Message-ID: <44881.c412671588@nixpkgs.nixlore.dev>
In-Reply-To: <44881@nixpkgs.nixlore.dev>
References: <44881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44881#issuecomment-412671588
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44881&attempt_id=7869d35c-c307-45f5-b0ec-3eab1cf83a07)

Attempted: checksec

Partial log (click to expand)
```
building
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ab6m4bhfnya6x96pks1l3wqg03bihi54-checksec-1.5
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ab6m4bhfnya6x96pks1l3wqg03bihi54-checksec-1.5/bin
patching script interpreter paths in /nix/store/ab6m4bhfnya6x96pks1l3wqg03bihi54-checksec-1.5
checking for references to /build in /nix/store/ab6m4bhfnya6x96pks1l3wqg03bihi54-checksec-1.5...
/nix/store/ab6m4bhfnya6x96pks1l3wqg03bihi54-checksec-1.5
```
