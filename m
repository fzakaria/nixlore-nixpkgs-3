From: "eduarrrd" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: qtcreator 3.3
Date: Thu, 01 Jan 2015 23:45:30 +0000
Message-ID: <5524.c68502595@nixpkgs.nixlore.dev>
In-Reply-To: <5524@nixpkgs.nixlore.dev>
References: <5524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5524#issuecomment-68502595
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like docs aren't happy any more ...

```
make flags: SHELL=/nix/store/r5sxfcwq9324xvcd1z312kb9kkddqvld-bash-4.3-p30/bin/bash    docs 
building html_docs
SRCDIR=/tmp/nix-build-qtcreator-3.2.1.drv-0/qt-creator-opensource-src-3.2.1/doc OUTDIR=/tmp/nix-build-qtcreator-3.2.1.drv-0/qt-creator-opensource-src-3.2.1/doc/html QTC_VERSION=3.2.1 QTC_VERSION_TAG=321 QTC_LICENSE_TYPE=opensource QT_INSTALL_DOCS=/nix/store/37nvcxk6dyzfn3h3603qd2kbz2m4z069-qt-5.3.2/doc QDOC_INDEX_DIR=/nix/store/37nvcxk6dyzfn3h3603qd2kbz2m4z069-qt-5.3.2/doc /nix/store/37nvcxk6dyzfn3h3603qd2kbz2m4z069-qt-5.3.2/bin/qdoc /tmp/nix-build-qtcreator-3.2.1.drv-0/qt-creator-opensource-src-3.2.1/doc/qtcreator.qdocconf
/tmp/nix-build-qtcreator-3.2.1.drv-0/qt-creator-opensource-src-3.2.1/doc/qtcreator.qdocconf:3: error: Cannot open file '/nix/store/37nvcxk6dyzfn3h3603qd2kbz2m4z069-qt-5.3.2/doc/global/qt-html-templates-offline.qdocconf': No such file or directory
Cannot open file '/nix/store/37nvcxk6dyzfn3h3603qd2kbz2m4z069-qt-5.3.2/doc/global/qt-html-templates-offline.qdocconf': No such file or directory

Aborting
building dev_html_docs
SRCDIR=/tmp/nix-build-qtcreator-3.2.1.drv-0/qt-creator-opensource-src-3.2.1/doc OUTDIR=/tmp/nix-build-qtcreator-3.2.1.drv-0/qt-creator-opensource-src-3.2.1/doc/html-dev QTC_VERSION=3.2.1 QTC_VERSION_TAG=321 QTC_LICENSE_TYPE=opensource QT_INSTALL_DOCS=/nix/store/37nvcxk6dyzfn3h3603qd2kbz2m4z069-qt-5.3.2/doc QDOC_INDEX_DIR=/nix/store/37nvcxk6dyzfn3h3603qd2kbz2m4z069-qt-5.3.2/doc /nix/store/37nvcxk6dyzfn3h3603qd2kbz2m4z069-qt-5.3.2/bin/qdoc /tmp/nix-build-qtcreator-3.2.1.drv-0/qt-creator-opensource-src-3.2.1/doc/api/qtcreator-dev.qdocconf
make: *** [html_docs] Error 1
make: *** Waiting for unfinished jobs....
/tmp/nix-build-qtcreator-3.2.1.drv-0/qt-creator-opensource-src-3.2.1/doc/api/qtcreator-dev.qdocconf:3: error: Cannot open file '/nix/store/37nvcxk6dyzfn3h3603qd2kbz2m4z069-qt-5.3.2/doc/global/qt-html-templates-offline.qdocconf': No such file or directory
Cannot open file '/nix/store/37nvcxk6dyzfn3h3603qd2kbz2m4z069-qt-5.3.2/doc/global/qt-html-templates-offline.qdocconf': No such file or directory

Aborting
make: *** [dev_html_docs] Error 1
builder for ‘/nix/store/wavv45bh437hxsr3q9hvrvlmpys0caaq-qtcreator-3.2.1.drv’ failed with exit code 2
error: build of ‘/nix/store/wavv45bh437hxsr3q9hvrvlmpys0caaq-qtcreator-3.2.1.drv’ failed
```
