From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.evdi: 1.5.0.2 -> 1.5.1
Date: Wed, 21 Nov 2018 19:19:58 +0000
Message-ID: <50754.c440781056@nixpkgs.nixlore.dev>
In-Reply-To: <50754@nixpkgs.nixlore.dev>
References: <50754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50754#issuecomment-440781056
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50754&attempt_id=e4f47a16-0948-4fcd-9808-b4540c19293c)

Attempted: linuxPackages.evdi

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/71w11b5ig5223yfs1v1yffjc4vccf9wg-evdi-1.5.1
shrinking /nix/store/71w11b5ig5223yfs1v1yffjc4vccf9wg-evdi-1.5.1/lib/libevdi.so
shrinking /nix/store/71w11b5ig5223yfs1v1yffjc4vccf9wg-evdi-1.5.1/lib/modules/4.14.82/kernel/drivers/gpu/drm/evdi/evdi.ko
wrong ELF type
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/71w11b5ig5223yfs1v1yffjc4vccf9wg-evdi-1.5.1/lib
patching script interpreter paths in /nix/store/71w11b5ig5223yfs1v1yffjc4vccf9wg-evdi-1.5.1
checking for references to /build in /nix/store/71w11b5ig5223yfs1v1yffjc4vccf9wg-evdi-1.5.1...
wrong ELF type
/nix/store/71w11b5ig5223yfs1v1yffjc4vccf9wg-evdi-1.5.1
```
