From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parity: 1.10.8 -> 1.10.9
Date: Thu, 12 Jul 2018 13:59:54 +0000
Message-ID: <43411.c404522060@nixpkgs.nixlore.dev>
In-Reply-To: <43411@nixpkgs.nixlore.dev>
References: <43411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43411#issuecomment-404522060
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43411&attempt_id=404b17ef-c81a-4b13-bd70-ddf217df8167)

Attempted: parity

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8zwfki2h8gcfjn73q3mff7fa765l0785-parity-1.10.9
shrinking /nix/store/8zwfki2h8gcfjn73q3mff7fa765l0785-parity-1.10.9/bin/librlp_derive.so
shrinking /nix/store/8zwfki2h8gcfjn73q3mff7fa765l0785-parity-1.10.9/bin/parity
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8zwfki2h8gcfjn73q3mff7fa765l0785-parity-1.10.9/bin
patching script interpreter paths in /nix/store/8zwfki2h8gcfjn73q3mff7fa765l0785-parity-1.10.9
checking for references to /build in /nix/store/8zwfki2h8gcfjn73q3mff7fa765l0785-parity-1.10.9...
/nix/store/8zwfki2h8gcfjn73q3mff7fa765l0785-parity-1.10.9
```
