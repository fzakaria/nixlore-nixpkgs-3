From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newlib: 3.0.0 -> 3.0.0.20180802
Date: Fri, 09 Nov 2018 15:53:19 +0000
Message-ID: <50029.c437402395@nixpkgs.nixlore.dev>
In-Reply-To: <50029@nixpkgs.nixlore.dev>
References: <50029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50029#issuecomment-437402395
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50029&attempt_id=bd5790e9-7053-41b1-bd70-de51bbc43869)

Attempted: pkgsCross.arm-embedded.newlib

Partial log (click to expand)
```
shrinking /nix/store/8s6sqxikj3ha5m91p1q06wpknwply7c1-newlib-3.0.0.20180802-arm-none-eabi/arm-none-eabi/lib/redboot-crt0.o
wrong ELF type
shrinking /nix/store/8s6sqxikj3ha5m91p1q06wpknwply7c1-newlib-3.0.0.20180802-arm-none-eabi/arm-none-eabi/lib/linux-crt0.o
wrong ELF type
shrinking /nix/store/8s6sqxikj3ha5m91p1q06wpknwply7c1-newlib-3.0.0.20180802-arm-none-eabi/arm-none-eabi/lib/rdpmon-crt0.o
wrong ELF type
shrinking /nix/store/8s6sqxikj3ha5m91p1q06wpknwply7c1-newlib-3.0.0.20180802-arm-none-eabi/arm-none-eabi/lib/crt0.o
wrong ELF type
arm-none-eabi-strip is /nix/store/z6pvjan22wqxcg787kyw89jl64dhh2ks-arm-none-eabi-binutils-2.30/bin/arm-none-eabi-strip
patching script interpreter paths in /nix/store/8s6sqxikj3ha5m91p1q06wpknwply7c1-newlib-3.0.0.20180802-arm-none-eabi
```
