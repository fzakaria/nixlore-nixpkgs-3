From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cataclysm-dda{,-git}: move common attributes to common.nix
Date: Thu, 02 Aug 2018 01:44:48 +0000
Message-ID: <43080.c409778288@nixpkgs.nixlore.dev>
In-Reply-To: <43080@nixpkgs.nixlore.dev>
References: <43080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43080#issuecomment-409778288
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43080&attempt_id=0456aacb-8706-4dc7-a369-955aa8917378)

Attempted: cataclysm-dda, cataclysm-dda-git

Partial log (click to expand)
```
LOCALE_DIR=/nix/store/mmx3zzdbd3s6fw3lx2v2i4z68flqfa69-cataclysm-dda-git-2018-07-15/share/locale lang/compile_mo.sh all
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mmx3zzdbd3s6fw3lx2v2i4z68flqfa69-cataclysm-dda-git-2018-07-15
shrinking /nix/store/mmx3zzdbd3s6fw3lx2v2i4z68flqfa69-cataclysm-dda-git-2018-07-15/bin/cataclysm-tiles
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mmx3zzdbd3s6fw3lx2v2i4z68flqfa69-cataclysm-dda-git-2018-07-15/bin
patching script interpreter paths in /nix/store/mmx3zzdbd3s6fw3lx2v2i4z68flqfa69-cataclysm-dda-git-2018-07-15
checking for references to /build in /nix/store/mmx3zzdbd3s6fw3lx2v2i4z68flqfa69-cataclysm-dda-git-2018-07-15...
/nix/store/sny5vgjqs251z4xfc8jbcidazz7bm7ch-cataclysm-dda-0.C
/nix/store/mmx3zzdbd3s6fw3lx2v2i4z68flqfa69-cataclysm-dda-git-2018-07-15
```
