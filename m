From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-themes-standard: 3.22.3 -> 3.27.90
Date: Wed, 14 Mar 2018 17:18:18 +0000
Message-ID: <36995.c373103955@nixpkgs.nixlore.dev>
In-Reply-To: <36995@nixpkgs.nixlore.dev>
References: <36995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36995#issuecomment-373103955
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36995&attempt_id=e5ac7c9f-c2f3-452f-be5e-3d870bf9aff9)

Attempted: gnome-themes-standard

Partial log (click to expand)
```
glibPreFixupPhase
hicolorPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bawbjvlldazy2xmvhkq478709ygg04by-gnome-themes-standard-3.27.90
shrinking /nix/store/bawbjvlldazy2xmvhkq478709ygg04by-gnome-themes-standard-3.27.90/lib/gtk-2.0/2.10.0/engines/libadwaita.so
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/bawbjvlldazy2xmvhkq478709ygg04by-gnome-themes-standard-3.27.90/lib 
patching script interpreter paths in /nix/store/bawbjvlldazy2xmvhkq478709ygg04by-gnome-themes-standard-3.27.90
checking for references to /tmp/nix-build-gnome-themes-standard-3.27.90.drv-0 in /nix/store/bawbjvlldazy2xmvhkq478709ygg04by-gnome-themes-standard-3.27.90...
/nix/store/bawbjvlldazy2xmvhkq478709ygg04by-gnome-themes-standard-3.27.90
```
