From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Firefox 61
Date: Wed, 27 Jun 2018 06:27:04 +0000
Message-ID: <42631.c400557333@nixpkgs.nixlore.dev>
In-Reply-To: <42631@nixpkgs.nixlore.dev>
References: <42631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42631#issuecomment-400557333
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42631&attempt_id=9ac68ec0-fbf1-443b-a495-81302abf5387)

Attempted: firefox

The following builds were skipped because they don't evaluate on x86_64-linux: firefox-bin

Partial log (click to expand)
```
glibPreFixupPhase
glibPreFixupPhase
hicolorPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/a5ncwjj17rg8q50nk0n1bmr83jy7sr32-adwaita-icon-theme-3.28.0
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/a5ncwjj17rg8q50nk0n1bmr83jy7sr32-adwaita-icon-theme-3.28.0
checking for references to /build in /nix/store/a5ncwjj17rg8q50nk0n1bmr83jy7sr32-adwaita-icon-theme-3.28.0...
cannot build derivation '/nix/store/zpsklm7mbq4zbqvw1lvr690r6f1gv8ww-firefox-61.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/zpsklm7mbq4zbqvw1lvr690r6f1gv8ww-firefox-61.0.drv' failed
```
