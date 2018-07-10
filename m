From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt511.qtbase: fix darwin build
Date: Tue, 10 Jul 2018 16:11:54 +0000
Message-ID: <43290.c403879710@nixpkgs.nixlore.dev>
In-Reply-To: <43290@nixpkgs.nixlore.dev>
References: <43290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43290#issuecomment-403879710
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43290&attempt_id=f5df6cdc-af54-4588-ac87-933a48c0fbcb)

Attempted: qt511.qtbase

Partial log (click to expand)
```
Removing empty /nix/store/1rp51m0razh8mi180g9zr2xygfwkgsr6-qtbase-5.11.1/bin/ and (possibly) its parents
Moving /nix/store/sl2gib0qg5d9gajmv277ybwr9jywa5d6-qtbase-5.11.1-bin/bin/uic to /nix/store/fp17bwd9bq1bx6z6w24zxcmsqrn5gz3l-qtbase-5.11.1-dev/bin/uic
rmdir: failed to remove '/nix/store/sl2gib0qg5d9gajmv277ybwr9jywa5d6-qtbase-5.11.1-bin/bin': Directory not empty
updateToolPath: Updating `/nix/store/sl2gib0qg5d9gajmv277ybwr9jywa5d6-qtbase-5.11.1-bin/bin/moc' in `/nix/store/fp17bwd9bq1bx6z6w24zxcmsqrn5gz3l-qtbase-5.11.1-dev/lib/cmake/Qt5Core/Qt5CoreConfigExtras.cmake\'...
updateToolPath: Updating `/nix/store/sl2gib0qg5d9gajmv277ybwr9jywa5d6-qtbase-5.11.1-bin/bin/qmake' in `/nix/store/fp17bwd9bq1bx6z6w24zxcmsqrn5gz3l-qtbase-5.11.1-dev/lib/cmake/Qt5Core/Qt5CoreConfigExtras.cmake\'...
updateToolPath: Updating `/nix/store/sl2gib0qg5d9gajmv277ybwr9jywa5d6-qtbase-5.11.1-bin/bin/rcc' in `/nix/store/fp17bwd9bq1bx6z6w24zxcmsqrn5gz3l-qtbase-5.11.1-dev/lib/cmake/Qt5Core/Qt5CoreConfigExtras.cmake\'...
updateToolPath: Updating `/nix/store/sl2gib0qg5d9gajmv277ybwr9jywa5d6-qtbase-5.11.1-bin/bin/uic' in `/nix/store/fp17bwd9bq1bx6z6w24zxcmsqrn5gz3l-qtbase-5.11.1-dev/lib/cmake/Qt5Widgets/Qt5WidgetsConfigExtras.cmake\'...
Moving /nix/store/sl2gib0qg5d9gajmv277ybwr9jywa5d6-qtbase-5.11.1-bin/bin to /nix/store/fp17bwd9bq1bx6z6w24zxcmsqrn5gz3l-qtbase-5.11.1-dev/bin
rmdir: failed to remove '/nix/store/sl2gib0qg5d9gajmv277ybwr9jywa5d6-qtbase-5.11.1-bin': Directory not empty
/nix/store/sl2gib0qg5d9gajmv277ybwr9jywa5d6-qtbase-5.11.1-bin
```
