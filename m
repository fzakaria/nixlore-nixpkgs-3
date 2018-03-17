From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpc-qt: 17.11 -> 18.03
Date: Sat, 17 Mar 2018 08:03:19 +0000
Message-ID: <37229.c373902504@nixpkgs.nixlore.dev>
In-Reply-To: <37229@nixpkgs.nixlore.dev>
References: <37229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37229#issuecomment-373902504
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37229&attempt_id=2916c017-ad71-4e4b-9294-7e7e707351c7)

Attempted: mpc-qt

Partial log (click to expand)
```
/nix/store/rzzcpnwk0bjdq838jpngs3ddwbw1m07b-qtbase-5.10.1-dev/bin/qmake -install qinstall /private/tmp/nix-build-mpc-qt-18.03.drv-0/source/mpc-qt.desktop /nix/store/liy0cw7kzag13c84csvyhm58za8pf4sb-mpc-qt-18.03/share/applications/mpc-qt.desktop
/nix/store/rzzcpnwk0bjdq838jpngs3ddwbw1m07b-qtbase-5.10.1-dev/bin/qmake -install qinstall /private/tmp/nix-build-mpc-qt-18.03.drv-0/source/images/icon/mpc-qt.svg /nix/store/liy0cw7kzag13c84csvyhm58za8pf4sb-mpc-qt-18.03/share/icons/hicolor/scalable/apps/mpc-qt.svg
/nix/store/rzzcpnwk0bjdq838jpngs3ddwbw1m07b-qtbase-5.10.1-dev/bin/qmake -install qinstall /private/tmp/nix-build-mpc-qt-18.03.drv-0/source/resources/translations /nix/store/liy0cw7kzag13c84csvyhm58za8pf4sb-mpc-qt-18.03/share/mpc-qt/translations
post-installation fixup
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/liy0cw7kzag13c84csvyhm58za8pf4sb-mpc-qt-18.03/bin
patching script interpreter paths in /nix/store/liy0cw7kzag13c84csvyhm58za8pf4sb-mpc-qt-18.03
postPatchMkspecs
postPatchMkspecs
/nix/store/liy0cw7kzag13c84csvyhm58za8pf4sb-mpc-qt-18.03
```
