From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnu-efi: 3.0.8 -> 3.0.9
Date: Sat, 10 Nov 2018 01:03:51 +0000
Message-ID: <50097.c437542381@nixpkgs.nixlore.dev>
In-Reply-To: <50097@nixpkgs.nixlore.dev>
References: <50097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50097#issuecomment-437542381
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50097&attempt_id=1ac3bbbb-a0ac-4843-9481-29b37560def6)

Attempted: gnu-efi

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/nxz5qzngm04gm95jw5d78llnzxqg23sa-gnu-efi-3.0.9
shrinking /nix/store/nxz5qzngm04gm95jw5d78llnzxqg23sa-gnu-efi-3.0.9/lib/crt0-efi-aarch64.o
wrong ELF type
strip is /nix/store/426i2d272x6c8j4shwl1377xj2cf1ijj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nxz5qzngm04gm95jw5d78llnzxqg23sa-gnu-efi-3.0.9/lib
patching script interpreter paths in /nix/store/nxz5qzngm04gm95jw5d78llnzxqg23sa-gnu-efi-3.0.9
checking for references to /build in /nix/store/nxz5qzngm04gm95jw5d78llnzxqg23sa-gnu-efi-3.0.9...
wrong ELF type
/nix/store/nxz5qzngm04gm95jw5d78llnzxqg23sa-gnu-efi-3.0.9
```
