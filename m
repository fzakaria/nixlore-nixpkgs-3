From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-themes-standard: 3.22.3 -> 3.27.90
Date: Fri, 16 Mar 2018 19:27:00 +0000
Message-ID: <37191.c373820446@nixpkgs.nixlore.dev>
In-Reply-To: <37191@nixpkgs.nixlore.dev>
References: <37191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37191#issuecomment-373820446
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37191&attempt_id=ed33e4fd-d4b0-49b7-8c69-834d85c12c5d)

Attempted: gnome-themes-standard

Partial log (click to expand)
```
glibPreFixupPhase
hicolorPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dqs6nzrh542r078a3iyh54q0nsjqmyn1-gnome-themes-standard-3.27.90
shrinking /nix/store/dqs6nzrh542r078a3iyh54q0nsjqmyn1-gnome-themes-standard-3.27.90/lib/gtk-2.0/2.10.0/engines/libadwaita.so
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/dqs6nzrh542r078a3iyh54q0nsjqmyn1-gnome-themes-standard-3.27.90/lib 
patching script interpreter paths in /nix/store/dqs6nzrh542r078a3iyh54q0nsjqmyn1-gnome-themes-standard-3.27.90
checking for references to /tmp/nix-build-gnome-themes-standard-3.27.90.drv-0 in /nix/store/dqs6nzrh542r078a3iyh54q0nsjqmyn1-gnome-themes-standard-3.27.90...
/nix/store/dqs6nzrh542r078a3iyh54q0nsjqmyn1-gnome-themes-standard-3.27.90
```
