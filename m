From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] latte-dock: 0.7.1 -> 0.7.3
Date: Tue, 27 Feb 2018 05:24:47 +0000
Message-ID: <35757.c368751638@nixpkgs.nixlore.dev>
In-Reply-To: <35757@nixpkgs.nixlore.dev>
References: <35757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35757#issuecomment-368751638
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35757&attempt_id=5179b5b4-ccf3-4062-9827-b18b31ba7647)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/i6w7jij1iijlc2xy7wkbipxs4k2l86n2-latte-dock-0.7.3
shrinking /nix/store/i6w7jij1iijlc2xy7wkbipxs4k2l86n2-latte-dock-0.7.3/bin/latte-dock
shrinking /nix/store/i6w7jij1iijlc2xy7wkbipxs4k2l86n2-latte-dock-0.7.3/lib/qt-5.10/qml/org/kde/latte/liblattedockplugin.so
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/i6w7jij1iijlc2xy7wkbipxs4k2l86n2-latte-dock-0.7.3/lib  /nix/store/i6w7jij1iijlc2xy7wkbipxs4k2l86n2-latte-dock-0.7.3/bin
patching script interpreter paths in /nix/store/i6w7jij1iijlc2xy7wkbipxs4k2l86n2-latte-dock-0.7.3
checking for references to /build in /nix/store/i6w7jij1iijlc2xy7wkbipxs4k2l86n2-latte-dock-0.7.3...
postPatchMkspecs
postPatchMkspecs
/nix/store/i6w7jij1iijlc2xy7wkbipxs4k2l86n2-latte-dock-0.7.3
```
