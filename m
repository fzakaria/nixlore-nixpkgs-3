From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.ena: 1.5.0 -> 1.5.2
Date: Tue, 27 Mar 2018 21:59:08 +0000
Message-ID: <37943.c376689731@nixpkgs.nixlore.dev>
In-Reply-To: <37943@nixpkgs.nixlore.dev>
References: <37943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37943#issuecomment-376689731
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37943&attempt_id=8fe13ebe-614f-4f04-991a-9b0a5c3d1b0a)

Attempted: linuxPackages.ena

Partial log (click to expand)
```
  LD [M]  /build/source/kernel/linux/ena/ena.ko
make[1]: Leaving directory '/nix/store/ppa9alxarcg75ps2xwpky5x88jc93ncy-linux-4.14.30-dev/lib/modules/4.14.30/build'
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/y7x5wgash3njlss0s4xhdp9c5mv5rbq4-ena-1.5.2-4.14.30
strip is hashed (/nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip)
stripping (with command strip and flags -S) in /nix/store/y7x5wgash3njlss0s4xhdp9c5mv5rbq4-ena-1.5.2-4.14.30/lib
patching script interpreter paths in /nix/store/y7x5wgash3njlss0s4xhdp9c5mv5rbq4-ena-1.5.2-4.14.30
checking for references to /build in /nix/store/y7x5wgash3njlss0s4xhdp9c5mv5rbq4-ena-1.5.2-4.14.30...
/nix/store/y7x5wgash3njlss0s4xhdp9c5mv5rbq4-ena-1.5.2-4.14.30
```
