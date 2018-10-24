From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r8168 backport
Date: Wed, 24 Oct 2018 10:23:46 +0000
Message-ID: <48984.c432601485@nixpkgs.nixlore.dev>
In-Reply-To: <48984@nixpkgs.nixlore.dev>
References: <48984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48984#issuecomment-432601485
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48984&attempt_id=8f0bdd66-6240-4161-955a-116ae74dc269)

Attempted: linuxPackages.r8168

Partial log (click to expand)
```
  LD [M]  /build/source/src/r8168.ko
make: Leaving directory '/nix/store/13r1dybm9f1xz0bl2s33qqi36cypbxzd-linux-4.14.78-dev/lib/modules/4.14.78/build'
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/50g0v566pfzkikpcxb1ffwi925sb32mf-r8168-4.14.78-8.046.00
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/50g0v566pfzkikpcxb1ffwi925sb32mf-r8168-4.14.78-8.046.00/lib
patching script interpreter paths in /nix/store/50g0v566pfzkikpcxb1ffwi925sb32mf-r8168-4.14.78-8.046.00
checking for references to /build in /nix/store/50g0v566pfzkikpcxb1ffwi925sb32mf-r8168-4.14.78-8.046.00...
/nix/store/50g0v566pfzkikpcxb1ffwi925sb32mf-r8168-4.14.78-8.046.00
```
