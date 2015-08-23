From: "akaWolf" <akaWolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qtcreator: refactor for using qt54; qt4SDK, qt5SDK: commented
Date: Sun, 23 Aug 2015 18:20:26 +0000
Message-ID: <9343.c133891546@nixpkgs.nixlore.dev>
In-Reply-To: <9343@nixpkgs.nixlore.dev>
References: <9343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9343#issuecomment-133891546
X-GitHub-Login: akaWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm. @bjornfor 

```
Info: creating cache file /tmp/nix-build-qtcreator-3.4.2.drv-1/qt-creator-opensource-src-3.4.2/.qmake.cache
no configure script, doing nothing
building
make flags: SHELL=/nix/store/zmd4jk4db5lgxb8l93mhkvr3x92g2sx2-bash-4.3-p39/bin/bash    docs 
SRCDIR=/tmp/nix-build-qtcreator-3.4.2.drv-1/qt-creator-opensource-src-3.4.2/doc OUTDIR=/tmp/nix-build-qtcreator-3.4.2.drv-1/qt-creator-opensource-src-3.4.2/doc/html QTC_VERSION=3.4.2 QTC_VERSION_TAG=342 QTC_LICENSE_TYPE=opensource QT_INSTALL_DOCS=/tmp/nix-build-qtcreator-3.4.2.drv-1/qmake-qtcreator-3.4.2/doc QDOC_INDEX_DIR=/tmp/nix-build-qtcreator-3.4.2.drv-1/qmake-qtcreator-3.4.2/doc /tmp/nix-build-qtcreator-3.4.2.drv-1/qmake-qtcreator-3.4.2/bin/qdoc /tmp/nix-build-qtcreator-3.4.2.drv-1/qt-creator-opensource-src-3.4.2/doc/qtcreator.qdocconf
/tmp/nix-build-qtcreator-3.4.2.drv-1/qt-creator-opensource-src-3.4.2/doc/qtcreator.qdocconf:3: error: Cannot open file '/tmp/nix-build-qtcreator-3.4.2.drv-1/qmake-qtcreator-3.4.2/doc/global/qt-html-templates-offline.qdocconf': No such file or directory
Cannot open file '/tmp/nix-build-qtcreator-3.4.2.drv-1/qmake-qtcreator-3.4.2/doc/global/qt-html-templates-offline.qdocconf': No such file or directory

Aborting
Makefile:325: recipe for target 'html_docs' failed
make: *** [html_docs] Error 1
builder for ‘/nix/store/43z933n2b93q016nzbs1rmmqdq5vhjr9-qtcreator-3.4.2.drv’ failed with exit code 2
error: build of ‘/nix/store/43z933n2b93q016nzbs1rmmqdq5vhjr9-qtcreator-3.4.2.drv’ failed
```
