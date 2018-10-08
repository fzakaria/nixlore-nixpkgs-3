From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packer: 1.2.5 -> 1.3.1
Date: Mon, 08 Oct 2018 17:52:48 +0000
Message-ID: <47923.c427923754@nixpkgs.nixlore.dev>
In-Reply-To: <47923@nixpkgs.nixlore.dev>
References: <47923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47923#issuecomment-427923754
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47923&attempt_id=23c2d8c0-c809-438c-81f2-b5ca6c81b6eb)

Attempted: packer

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mx3jvhnng04g2q89zpvi9b4ai2qphi28-packer-1.3.1-bin
shrinking /nix/store/mx3jvhnng04g2q89zpvi9b4ai2qphi28-packer-1.3.1-bin/bin/packer
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mx3jvhnng04g2q89zpvi9b4ai2qphi28-packer-1.3.1-bin/bin
patching script interpreter paths in /nix/store/mx3jvhnng04g2q89zpvi9b4ai2qphi28-packer-1.3.1-bin
checking for references to /build in /nix/store/mx3jvhnng04g2q89zpvi9b4ai2qphi28-packer-1.3.1-bin...
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
/nix/store/mx3jvhnng04g2q89zpvi9b4ai2qphi28-packer-1.3.1-bin
```
