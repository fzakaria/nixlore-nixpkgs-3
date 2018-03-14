From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] latte-dock: 0.7.3 -> 0.7.4
Date: Wed, 14 Mar 2018 22:13:52 +0000
Message-ID: <37030.c373192746@nixpkgs.nixlore.dev>
In-Reply-To: <37030@nixpkgs.nixlore.dev>
References: <37030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37030#issuecomment-373192746
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37030&attempt_id=65156246-b71d-47c4-b638-4d7604f1823e)

Attempted: latte-dock

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/ch34kkg2za0pay1yxc9khbkiq70ss28h-latte-dock-0.7.4
shrinking /nix/store/ch34kkg2za0pay1yxc9khbkiq70ss28h-latte-dock-0.7.4/bin/latte-dock
shrinking /nix/store/ch34kkg2za0pay1yxc9khbkiq70ss28h-latte-dock-0.7.4/lib/qt-5.10/qml/org/kde/latte/liblattedockplugin.so
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ch34kkg2za0pay1yxc9khbkiq70ss28h-latte-dock-0.7.4/lib  /nix/store/ch34kkg2za0pay1yxc9khbkiq70ss28h-latte-dock-0.7.4/bin
patching script interpreter paths in /nix/store/ch34kkg2za0pay1yxc9khbkiq70ss28h-latte-dock-0.7.4
checking for references to /build in /nix/store/ch34kkg2za0pay1yxc9khbkiq70ss28h-latte-dock-0.7.4...
postPatchMkspecs
postPatchMkspecs
/nix/store/ch34kkg2za0pay1yxc9khbkiq70ss28h-latte-dock-0.7.4
```
