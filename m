From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.pyqt5 is broken on master
Date: Tue, 19 Jul 2016 15:58:14 +0000
Message-ID: <17045.c233679712@nixpkgs.nixlore.dev>
In-Reply-To: <17045@nixpkgs.nixlore.dev>
References: <17045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17045#issuecomment-233679712
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ echo $(QMAKE -query)
QT_SYSROOT: QT_INSTALL_PREFIX:/tmp/nix-build-python3.5-PyQt-5.6.drv-0/tmp.gobMYXvQi2 QT_INSTALL_ARCHDATA:/tmp/nix-build-python3.5-PyQt-5.6.drv-0/tmp.gobMYXvQi2 QT_INSTALL_DATA:/tmp/nix-build-python3.5-PyQt-5.6.drv-0/tmp.gobMYXvQi2 QT_INSTALL_DOCS:/tmp/nix-build-python3.5-PyQt-5.6.drv-0/tmp.gobMYXvQi2/share/doc/qt5 QT_INSTALL_HEADERS:/tmp/nix-build-python3.5-PyQt-5.6.drv-0/tmp.gobMYXvQi2/include QT_INSTALL_LIBS:/tmp/nix-build-python3.5-PyQt-5.6.drv-0/tmp.gobMYXvQi2/lib QT_INSTALL_LIBEXECS:/tmp/nix-build-python3.5-PyQt-5.6.drv-0/tmp.gobMYXvQi2/libexec QT_INSTALL_BINS:/tmp/nix-build-python3.5-PyQt-5.6.drv-0/tmp.gobMYXvQi2/bin QT_INSTALL_TESTS:/tmp/nix-build-python3.5-PyQt-5.6.drv-0/tmp.gobMYXvQi2/tests QT_INSTALL_PLUGINS:/tmp/nix-build-python3.5-PyQt-5.6.drv-0/tmp.gobMYXvQi2/lib/qt5/plugins QT_INSTALL_IMPORTS:/tmp/nix-build-python3.5-PyQt-5.6.drv-0/tmp.gobMYXvQi2/lib/qt5/imports QT_INSTALL_QML:/tmp/nix-build-python3.5-PyQt-5.6.drv-0/tmp.gobMYXvQi2/lib/qt5/qml QT_INSTALL_TRANSLATIONS:/tmp/nix-build-python3.5-PyQt-5.6.drv-0/tmp.gobMYXvQi2/translations QT_INSTALL_CONFIGURATION:/tmp/nix-build-python3.5-PyQt-5.6.drv-0/tmp.gobMYXvQi2 QT_INSTALL_EXAMPLES:/tmp/nix-build-python3.5-PyQt-5.6.drv-0/tmp.gobMYXvQi2/examples QT_INSTALL_DEMOS:/tmp/nix-build-python3.5-PyQt-5.6.drv-0/tmp.gobMYXvQi2/examples QT_HOST_PREFIX:/tmp/nix-build-python3.5-PyQt-5.6.drv-0/tmp.gobMYXvQi2 QT_HOST_DATA:/tmp/nix-build-python3.5-PyQt-5.6.drv-0/tmp.gobMYXvQi2 QT_HOST_BINS:/tmp/nix-build-python3.5-PyQt-5.6.drv-0/tmp.gobMYXvQi2/bin QT_HOST_LIBS:/tmp/nix-build-python3.5-PyQt-5.6.drv-0/tmp.gobMYXvQi2/lib QMAKE_SPEC:linux-g++ QMAKE_XSPEC:linux-g++ QMAKE_VERSION:3.0 QT_VERSION:5.5.1
```

Shouldn't this be a path?
`QMAKE_XSPEC:linux-g++`
