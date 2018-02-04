From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plasma-integration: Fix font style name bug with Qt >= 5.8
Date: Sun, 04 Feb 2018 19:39:44 +0000
Message-ID: <34526.c362933325@nixpkgs.nixlore.dev>
In-Reply-To: <34526@nixpkgs.nixlore.dev>
References: <34526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34526#issuecomment-362933325
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34526&attempt_id=697a274d-3aac-46f6-8b3f-1cdbea56d561)

Partial log (click to expand)
```
glibPreFixupPhase
/nix/store/nrs5d9a43il7ybbd2mfncxi68k2mh300-plasma-integration-5.11.5
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/nrs5d9a43il7ybbd2mfncxi68k2mh300-plasma-integration-5.11.5
shrinking /nix/store/nrs5d9a43il7ybbd2mfncxi68k2mh300-plasma-integration-5.11.5/lib/qt-5.10/plugins/platformthemes/KDEPlasmaPlatformTheme.so
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/nrs5d9a43il7ybbd2mfncxi68k2mh300-plasma-integration-5.11.5/lib 
patching script interpreter paths in /nix/store/nrs5d9a43il7ybbd2mfncxi68k2mh300-plasma-integration-5.11.5
checking for references to /tmp/nix-build-plasma-integration-5.11.5.drv-0 in /nix/store/nrs5d9a43il7ybbd2mfncxi68k2mh300-plasma-integration-5.11.5...
postPatchMkspecs
```
