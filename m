From: "LinArcX" <LinArcX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot open qt cretor help
Date: Sun, 07 Jul 2019 12:19:46 +0000
Message-ID: <59580.c508995290@nixpkgs.nixlore.dev>
In-Reply-To: <59580@nixpkgs.nixlore.dev>
References: <59580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59580#issuecomment-508995290
X-GitHub-Login: LinArcX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A guy recommended me to use this:
`nix-shell -p qt5Full "(qtcreator.override {withDocumentation = true;})" --run qtcreator `.
But it gives me another error:
```  
these derivations will be built:
  /nix/store/vz9brvymn7nrrzs0c8aixc500v3rs0qr-qtcreator-4.9.1.drv
building '/nix/store/vz9brvymn7nrrzs0c8aixc500v3rs0qr-qtcreator-4.9.1.drv'...
unpacking sources
unpacking source archive /nix/store/r76y1hhvn13sjfg1r43zylxsg1ijrpj5-qt-creator-opensource-src-4.9.1.tar.xz
source root is qt-creator-opensource-src-4.9.1
setting SOURCE_DATE_EPOCH to timestamp 1558787173 of file qt-creator-opensource-src-4.9.1/tests/unit/unittest/utf8positionfromlinecolumn-test.cpp
patching sources
configuring
Info: creating stash file /build/qt-creator-opensource-src-4.9.1/.qmake.stash
Info: creating cache file /build/qt-creator-opensource-src-4.9.1/.qmake.cache
building
ln: failed to create symbolic link '/share': Permission denied
builder for '/nix/store/vz9brvymn7nrrzs0c8aixc500v3rs0qr-qtcreator-4.9.1.drv' failed with exit code 1
error: build of '/nix/store/vz9brvymn7nrrzs0c8aixc500v3rs0qr-qtcreator-4.9.1.drv' failed
```
