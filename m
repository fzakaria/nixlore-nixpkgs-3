From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpc-qt: 18.03 -> 18.08
Date: Wed, 08 Aug 2018 19:41:41 +0000
Message-ID: <44746.c411527746@nixpkgs.nixlore.dev>
In-Reply-To: <44746@nixpkgs.nixlore.dev>
References: <44746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44746#issuecomment-411527746
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44746&attempt_id=567429bb-9adc-4f92-aae1-95040accd07d)

Attempted: mpc-qt

Partial log (click to expand)
```
/nix/store/c5ad2bhb57knl88yn4fvmvglvrkb6w3m-qtbase-5.11.1-dev/bin/qmake -install qinstall /private/tmp/nix-build-mpc-qt-18.08.drv-0/source/mpc-qt.desktop /nix/store/70kanblcqx0i0d2bkvwj9vpa7dkh72f5-mpc-qt-18.08/share/applications/mpc-qt.desktop
/nix/store/c5ad2bhb57knl88yn4fvmvglvrkb6w3m-qtbase-5.11.1-dev/bin/qmake -install qinstall /private/tmp/nix-build-mpc-qt-18.08.drv-0/source/images/icon/mpc-qt.svg /nix/store/70kanblcqx0i0d2bkvwj9vpa7dkh72f5-mpc-qt-18.08/share/icons/hicolor/scalable/apps/mpc-qt.svg
/nix/store/c5ad2bhb57knl88yn4fvmvglvrkb6w3m-qtbase-5.11.1-dev/bin/qmake -install qinstall /private/tmp/nix-build-mpc-qt-18.08.drv-0/source/resources/translations /nix/store/70kanblcqx0i0d2bkvwj9vpa7dkh72f5-mpc-qt-18.08/share/mpc-qt/translations
post-installation fixup
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/70kanblcqx0i0d2bkvwj9vpa7dkh72f5-mpc-qt-18.08/bin
patching script interpreter paths in /nix/store/70kanblcqx0i0d2bkvwj9vpa7dkh72f5-mpc-qt-18.08
postPatchMkspecs
postPatchMkspecs
/nix/store/70kanblcqx0i0d2bkvwj9vpa7dkh72f5-mpc-qt-18.08
```
