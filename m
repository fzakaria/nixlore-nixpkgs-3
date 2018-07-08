From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-menus: 1.20.1 -> 1.21.0
Date: Sun, 08 Jul 2018 06:06:03 +0000
Message-ID: <43183.c403264977@nixpkgs.nixlore.dev>
In-Reply-To: <43183@nixpkgs.nixlore.dev>
References: <43183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43183#issuecomment-403264977
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43183&attempt_id=e9932e70-92e5-4d42-a225-8e8bb49a8509)

Attempted: mate.mate-menus

Partial log (click to expand)
```
glibPreFixupPhase
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3q42pbw9k7jimz7bjskcavl6lic263m5-mate-menus-1.21.0
shrinking /nix/store/3q42pbw9k7jimz7bjskcavl6lic263m5-mate-menus-1.21.0/lib/libmate-menu.so.2.4.9
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3q42pbw9k7jimz7bjskcavl6lic263m5-mate-menus-1.21.0/lib
patching script interpreter paths in /nix/store/3q42pbw9k7jimz7bjskcavl6lic263m5-mate-menus-1.21.0
checking for references to /build in /nix/store/3q42pbw9k7jimz7bjskcavl6lic263m5-mate-menus-1.21.0...
/nix/store/3q42pbw9k7jimz7bjskcavl6lic263m5-mate-menus-1.21.0
```
