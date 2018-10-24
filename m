From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r8168 backport
Date: Wed, 24 Oct 2018 10:22:33 +0000
Message-ID: <48984.c432601161@nixpkgs.nixlore.dev>
In-Reply-To: <48984@nixpkgs.nixlore.dev>
References: <48984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48984#issuecomment-432601161
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48984&attempt_id=71208e30-047c-4df5-9517-89f425b438ed)

Attempted: linuxPackages.r8168

Partial log (click to expand)
```
  LD [M]  /build/source/src/r8168.ko
make: Leaving directory '/nix/store/qxx4qya1ah29a9y0b11cckcy9zfs491j-linux-4.14.78-dev/lib/modules/4.14.78/build'
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2fjr455ns8mxy8bacm5zsffqdlxrhfyg-r8168-4.14.78-8.046.00
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2fjr455ns8mxy8bacm5zsffqdlxrhfyg-r8168-4.14.78-8.046.00/lib
patching script interpreter paths in /nix/store/2fjr455ns8mxy8bacm5zsffqdlxrhfyg-r8168-4.14.78-8.046.00
checking for references to /build in /nix/store/2fjr455ns8mxy8bacm5zsffqdlxrhfyg-r8168-4.14.78-8.046.00...
/nix/store/2fjr455ns8mxy8bacm5zsffqdlxrhfyg-r8168-4.14.78-8.046.00
```
