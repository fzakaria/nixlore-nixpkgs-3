From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] udisks slimming
Date: Sat, 07 Jul 2018 13:57:38 +0000
Message-ID: <42324.c403217545@nixpkgs.nixlore.dev>
In-Reply-To: <42324@nixpkgs.nixlore.dev>
References: <42324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42324#issuecomment-403217545
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42324&attempt_id=8f341920-ea8f-418e-9a8e-78e6cb013ce9)

Attempted: lvm2, ntfs3g, udisksMinimal

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/84apsk775q7ldrzcvhlv5fvlk73fp7f8-udisks-2.7.6-dev
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/84apsk775q7ldrzcvhlv5fvlk73fp7f8-udisks-2.7.6-dev/lib
patching script interpreter paths in /nix/store/84apsk775q7ldrzcvhlv5fvlk73fp7f8-udisks-2.7.6-dev
checking for references to /build in /nix/store/84apsk775q7ldrzcvhlv5fvlk73fp7f8-udisks-2.7.6-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/k0fgkbcabx44zzjfis1yr3d733dzabqa-udisks-2.7.6-devdoc
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/k0fgkbcabx44zzjfis1yr3d733dzabqa-udisks-2.7.6-devdoc
checking for references to /build in /nix/store/k0fgkbcabx44zzjfis1yr3d733dzabqa-udisks-2.7.6-devdoc...
error: build of '/nix/store/7c1z3ylzxv4abim0rq51q87pwb6v0h91-ntfs3g-2017.3.23.drv' failed
```
