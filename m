From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5ct: 0.35 -> 0.36
Date: Fri, 24 Aug 2018 04:36:21 +0000
Message-ID: <45542.c415648556@nixpkgs.nixlore.dev>
In-Reply-To: <45542@nixpkgs.nixlore.dev>
References: <45542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45542#issuecomment-415648556
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45542&attempt_id=87559b56-7957-4e1d-8e70-179af3634218)

Attempted: qt5ct

Partial log (click to expand)
```
shrinking /nix/store/0ndkn3xwgzkrrbbyymki7w897pj05dj6-qt5ct-0.36/lib/qt-5.11/plugins/styles/libqt5ct-style.so
shrinking /nix/store/0ndkn3xwgzkrrbbyymki7w897pj05dj6-qt5ct-0.36/lib/qt-5.11/plugins/platformthemes/libqt5ct.so
shrinking /nix/store/0ndkn3xwgzkrrbbyymki7w897pj05dj6-qt5ct-0.36/bin/qt5ct
/nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip is /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip
stripping (with command /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip and flags -S) in /nix/store/0ndkn3xwgzkrrbbyymki7w897pj05dj6-qt5ct-0.36/lib  /nix/store/0ndkn3xwgzkrrbbyymki7w897pj05dj6-qt5ct-0.36/bin
patching script interpreter paths in /nix/store/0ndkn3xwgzkrrbbyymki7w897pj05dj6-qt5ct-0.36
checking for references to /build in /nix/store/0ndkn3xwgzkrrbbyymki7w897pj05dj6-qt5ct-0.36...
postPatchMkspecs
postPatchMkspecs
/nix/store/0ndkn3xwgzkrrbbyymki7w897pj05dj6-qt5ct-0.36
```
