From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newlib: 3.0.0 -> 3.0.0.20180802
Date: Fri, 09 Nov 2018 15:58:13 +0000
Message-ID: <50029.c437404307@nixpkgs.nixlore.dev>
In-Reply-To: <50029@nixpkgs.nixlore.dev>
References: <50029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50029#issuecomment-437404307
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50029&attempt_id=35700220-7453-4f15-936b-12d077156dc4)

Attempted: pkgsCross.arm-embedded.newlib

Partial log (click to expand)
```
shrinking /nix/store/mj0nkxvb850k2jarpf2b285i57mb09a4-newlib-3.0.0.20180802-arm-none-eabi/arm-none-eabi/lib/linux-crt0.o
wrong ELF type
shrinking /nix/store/mj0nkxvb850k2jarpf2b285i57mb09a4-newlib-3.0.0.20180802-arm-none-eabi/arm-none-eabi/lib/crt0.o
wrong ELF type
shrinking /nix/store/mj0nkxvb850k2jarpf2b285i57mb09a4-newlib-3.0.0.20180802-arm-none-eabi/arm-none-eabi/lib/cpu-init/rdimon-aem.o
wrong ELF type
shrinking /nix/store/mj0nkxvb850k2jarpf2b285i57mb09a4-newlib-3.0.0.20180802-arm-none-eabi/arm-none-eabi/lib/rdimon-crt0.o
wrong ELF type
arm-none-eabi-strip is /nix/store/0l03baa089z1d650nbnqzskw3gykninl-arm-none-eabi-binutils-2.30/bin/arm-none-eabi-strip
patching script interpreter paths in /nix/store/mj0nkxvb850k2jarpf2b285i57mb09a4-newlib-3.0.0.20180802-arm-none-eabi
```
