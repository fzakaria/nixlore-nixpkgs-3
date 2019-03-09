From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `qmake -query` gives wrong output
Date: Sat, 09 Mar 2019 00:01:26 +0000
Message-ID: <56357.c471119579@nixpkgs.nixlore.dev>
In-Reply-To: <56357@nixpkgs.nixlore.dev>
References: <56357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56357#issuecomment-471119579
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With my proposed patch, these are the correct paths:
```
$ /nix/store/aci0wnz3wh22z7ax954njc5i096rb3nc-qtbase-5.11.3-dev/bin/qmake -query
QT_SYSROOT:
QT_INSTALL_PREFIX:/nix/store/frz3v2pgr0vzv38p8ci78rp63ggwx704-qtbase-5.11.3
QT_INSTALL_ARCHDATA:/nix/store/frz3v2pgr0vzv38p8ci78rp63ggwx704-qtbase-5.11.3
QT_INSTALL_DATA:/nix/store/frz3v2pgr0vzv38p8ci78rp63ggwx704-qtbase-5.11.3
QT_INSTALL_DOCS:/nix/store/frz3v2pgr0vzv38p8ci78rp63ggwx704-qtbase-5.11.3/share/doc/qt-5.11
QT_INSTALL_HEADERS:/nix/store/aci0wnz3wh22z7ax954njc5i096rb3nc-qtbase-5.11.3-dev/include
QT_INSTALL_LIBS:/nix/store/frz3v2pgr0vzv38p8ci78rp63ggwx704-qtbase-5.11.3/lib
QT_INSTALL_LIBEXECS:/nix/store/frz3v2pgr0vzv38p8ci78rp63ggwx704-qtbase-5.11.3/libexec
QT_INSTALL_BINS:/nix/store/frz3v2pgr0vzv38p8ci78rp63ggwx704-qtbase-5.11.3/bin
QT_INSTALL_TESTS:/nix/store/frz3v2pgr0vzv38p8ci78rp63ggwx704-qtbase-5.11.3/tests
QT_INSTALL_PLUGINS:/nix/store/k1601166mdw2rp15rjkpd085ph0qgr74-qtbase-5.11.3-bin/lib/qt-5.11/plugins
QT_INSTALL_IMPORTS:/nix/store/frz3v2pgr0vzv38p8ci78rp63ggwx704-qtbase-5.11.3/imports
QT_INSTALL_QML:/nix/store/frz3v2pgr0vzv38p8ci78rp63ggwx704-qtbase-5.11.3/qml
QT_INSTALL_TRANSLATIONS:/nix/store/frz3v2pgr0vzv38p8ci78rp63ggwx704-qtbase-5.11.3/translations
QT_INSTALL_CONFIGURATION:/nix/store/frz3v2pgr0vzv38p8ci78rp63ggwx704-qtbase-5.11.3
QT_INSTALL_EXAMPLES:/nix/store/frz3v2pgr0vzv38p8ci78rp63ggwx704-qtbase-5.11.3/examples
QT_INSTALL_DEMOS:/nix/store/frz3v2pgr0vzv38p8ci78rp63ggwx704-qtbase-5.11.3/examples
QT_HOST_PREFIX:/nix/store/frz3v2pgr0vzv38p8ci78rp63ggwx704-qtbase-5.11.3
QT_HOST_DATA:/nix/store/frz3v2pgr0vzv38p8ci78rp63ggwx704-qtbase-5.11.3
QT_HOST_BINS:/nix/store/aci0wnz3wh22z7ax954njc5i096rb3nc-qtbase-5.11.3-dev/bin
QT_HOST_LIBS:/nix/store/frz3v2pgr0vzv38p8ci78rp63ggwx704-qtbase-5.11.3/lib
QMAKE_SPEC:linux-g++
QMAKE_XSPEC:linux-g++
QMAKE_VERSION:3.1
QT_VERSION:5.11.3
```
