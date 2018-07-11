From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qalculate-gtk: 2.6.0 -> 2.6.1
Date: Wed, 11 Jul 2018 08:04:35 +0000
Message-ID: <43327.c404081561@nixpkgs.nixlore.dev>
In-Reply-To: <43327@nixpkgs.nixlore.dev>
References: <43327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43327#issuecomment-404081561
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43327&attempt_id=8ad0cf0c-25c4-42d5-ad77-379e10d27385)

Attempted: qalculate-gtk

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/pw8fpnyhczfg8v2b41kx96nq77r175b0-qalculate-gtk-2.6.1/bin/qalculate-gtk
shrinking RPATHs of ELF executables and libraries in /nix/store/pw8fpnyhczfg8v2b41kx96nq77r175b0-qalculate-gtk-2.6.1
shrinking /nix/store/pw8fpnyhczfg8v2b41kx96nq77r175b0-qalculate-gtk-2.6.1/bin/.qalculate-gtk-wrapped
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pw8fpnyhczfg8v2b41kx96nq77r175b0-qalculate-gtk-2.6.1/bin
patching script interpreter paths in /nix/store/pw8fpnyhczfg8v2b41kx96nq77r175b0-qalculate-gtk-2.6.1
checking for references to /build in /nix/store/pw8fpnyhczfg8v2b41kx96nq77r175b0-qalculate-gtk-2.6.1...
/nix/store/pw8fpnyhczfg8v2b41kx96nq77r175b0-qalculate-gtk-2.6.1
```
