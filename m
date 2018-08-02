From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cataclysm-dda{,-git}: move common attributes to common.nix
Date: Thu, 02 Aug 2018 02:19:18 +0000
Message-ID: <43080.c409784033@nixpkgs.nixlore.dev>
In-Reply-To: <43080@nixpkgs.nixlore.dev>
References: <43080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43080#issuecomment-409784033
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43080&attempt_id=c0e6c713-455a-49aa-979b-06f10e4185e9)

Attempted: cataclysm-dda, cataclysm-dda-git

Partial log (click to expand)
```
LOCALE_DIR=/nix/store/la65c8l3941085jwgy5haiwli8x0qagw-cataclysm-dda-git-2018-07-15/share/locale lang/compile_mo.sh all
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/la65c8l3941085jwgy5haiwli8x0qagw-cataclysm-dda-git-2018-07-15
shrinking /nix/store/la65c8l3941085jwgy5haiwli8x0qagw-cataclysm-dda-git-2018-07-15/bin/cataclysm-tiles
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/la65c8l3941085jwgy5haiwli8x0qagw-cataclysm-dda-git-2018-07-15/bin
patching script interpreter paths in /nix/store/la65c8l3941085jwgy5haiwli8x0qagw-cataclysm-dda-git-2018-07-15
checking for references to /build in /nix/store/la65c8l3941085jwgy5haiwli8x0qagw-cataclysm-dda-git-2018-07-15...
/nix/store/xnyp50yi0kx568g0ijglrnaqba64libn-cataclysm-dda-0.C
/nix/store/la65c8l3941085jwgy5haiwli8x0qagw-cataclysm-dda-git-2018-07-15
```
