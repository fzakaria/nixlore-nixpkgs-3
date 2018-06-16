From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snes9x-gtk: 1.54.1 -> 1.56.1
Date: Sat, 16 Jun 2018 01:22:31 +0000
Message-ID: <42085.c397776765@nixpkgs.nixlore.dev>
In-Reply-To: <42085@nixpkgs.nixlore.dev>
References: <42085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42085#issuecomment-397776765
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42085&attempt_id=3247980c-d4ed-4f48-b28c-5f634c7699d9)

Attempted: snes9x-gtk

Partial log (click to expand)
```
installing
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ylm4x7g4sld49p4nq7r7n2yvwrcbdixq-snes9x-gtk-1.56.1
shrinking /nix/store/ylm4x7g4sld49p4nq7r7n2yvwrcbdixq-snes9x-gtk-1.56.1/bin/snes9x-gtk
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ylm4x7g4sld49p4nq7r7n2yvwrcbdixq-snes9x-gtk-1.56.1/bin
patching script interpreter paths in /nix/store/ylm4x7g4sld49p4nq7r7n2yvwrcbdixq-snes9x-gtk-1.56.1
checking for references to /build in /nix/store/ylm4x7g4sld49p4nq7r7n2yvwrcbdixq-snes9x-gtk-1.56.1...
/nix/store/ylm4x7g4sld49p4nq7r7n2yvwrcbdixq-snes9x-gtk-1.56.1
```
