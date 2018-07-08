From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx-configtool: 0.4.9 -> 0.4.10
Date: Sun, 08 Jul 2018 09:36:49 +0000
Message-ID: <43203.c403275344@nixpkgs.nixlore.dev>
In-Reply-To: <43203@nixpkgs.nixlore.dev>
References: <43203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43203#issuecomment-403275344
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43203&attempt_id=e55a38ca-3ab2-4ffe-b553-f9486f8991dd)

Attempted: fcitx-configtool

Partial log (click to expand)
```
glibPreFixupPhase
hicolorPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1m5issk7jh4ka11m9v3amkr7qmmwi0pa-fcitx-configtool-0.4.10
shrinking /nix/store/1m5issk7jh4ka11m9v3amkr7qmmwi0pa-fcitx-configtool-0.4.10/bin/.fcitx-config-gtk3-wrapped
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1m5issk7jh4ka11m9v3amkr7qmmwi0pa-fcitx-configtool-0.4.10/bin 
patching script interpreter paths in /nix/store/1m5issk7jh4ka11m9v3amkr7qmmwi0pa-fcitx-configtool-0.4.10
checking for references to /tmp/nix-build-fcitx-configtool-0.4.10.drv-0 in /nix/store/1m5issk7jh4ka11m9v3amkr7qmmwi0pa-fcitx-configtool-0.4.10...
/nix/store/1m5issk7jh4ka11m9v3amkr7qmmwi0pa-fcitx-configtool-0.4.10
```
