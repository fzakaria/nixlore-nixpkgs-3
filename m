From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libetpan: 1.6 -> 1.8
Date: Thu, 08 Mar 2018 05:35:57 +0000
Message-ID: <36488.c371384663@nixpkgs.nixlore.dev>
In-Reply-To: <36488@nixpkgs.nixlore.dev>
References: <36488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36488#issuecomment-371384663
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36488&attempt_id=722ec648-7242-4434-afc9-6ef3e5a443b2)

Partial log (click to expand)
```
installing
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/86yazdq1zjwlwr5vm935c2lb7r0rgfd5-mailcore2-0.6.2
shrinking /nix/store/86yazdq1zjwlwr5vm935c2lb7r0rgfd5-mailcore2-0.6.2/lib/libMailCore.so
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/86yazdq1zjwlwr5vm935c2lb7r0rgfd5-mailcore2-0.6.2/lib
patching script interpreter paths in /nix/store/86yazdq1zjwlwr5vm935c2lb7r0rgfd5-mailcore2-0.6.2
checking for references to /build in /nix/store/86yazdq1zjwlwr5vm935c2lb7r0rgfd5-mailcore2-0.6.2...
/nix/store/86yazdq1zjwlwr5vm935c2lb7r0rgfd5-mailcore2-0.6.2
```
