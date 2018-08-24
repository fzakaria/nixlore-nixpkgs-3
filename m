From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkcs11helper: 1.25 -> 1.25.1
Date: Fri, 24 Aug 2018 09:16:48 +0000
Message-ID: <45546.c415702827@nixpkgs.nixlore.dev>
In-Reply-To: <45546@nixpkgs.nixlore.dev>
References: <45546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45546#issuecomment-415702827
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45546&attempt_id=7e126a08-f68c-4a27-a3f6-76970e548540)

Attempted: meo

Partial log (click to expand)
```
make[5]: Entering directory '/build/qt-everywhere-opensource-src-4.8.7/tools/assistant/tools/qhelpgenerator'
make[5]: 'Makefile' is up to date.
make[5]: Leaving directory '/build/qt-everywhere-opensource-src-4.8.7/tools/assistant/tools/qhelpgenerator'
g++ -c -pipe -O2 -Wall -W -D_REENTRANT -DQT_NO_DEBUG -DQT_SQL_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -D_LARGEFILE64_SOURCE -D_LARGEFILE_SOURCE -DQT_SHARED -I../../../../mkspecs/linux-g++ -I. -I../../../../include/QtCore -I../../../../include/QtNetwork -I../../../../include/QtGui -I../../../../include/QtSql -I../../../../include -I../../../../include/QtHelp -I.moc/release-shared -o .obj/release-shared/helpgenerator.o ../shared/helpgenerator.cpp
g++ -c -pipe -O2 -Wall -W -D_REENTRANT -DQT_NO_DEBUG -DQT_SQL_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -D_LARGEFILE64_SOURCE -D_LARGEFILE_SOURCE -DQT_SHARED -I../../../../mkspecs/linux-g++ -I. -I../../../../include/QtCore -I../../../../include/QtNetwork -I../../../../include/QtGui -I../../../../include/QtSql -I../../../../include -I../../../../include/QtHelp -I.moc/release-shared -o .obj/release-shared/main.o main.cpp
/build/qt-everywhere-opensource-src-4.8.7/bin/moc -DQT_NO_DEBUG -DQT_SQL_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -D_LARGEFILE64_SOURCE -D_LARGEFILE_SOURCE -DQT_SHARED -I../../../../mkspecs/linux-g++ -I. -I../../../../include/QtCore -I../../../../include/QtNetwork -I../../../../include/QtGui -I../../../../include/QtSql -I../../../../include -I../../../../include/QtHelp -I.moc/release-shared ../shared/helpgenerator.h -o .moc/release-shared/moc_helpgenerator.cpp
g++ -c -pipe -O2 -Wall -W -D_REENTRANT -DQT_NO_DEBUG -DQT_SQL_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -D_LARGEFILE64_SOURCE -D_LARGEFILE_SOURCE -DQT_SHARED -I../../../../mkspecs/linux-g++ -I. -I../../../../include/QtCore -I../../../../include/QtNetwork -I../../../../include/QtGui -I../../../../include/QtSql -I../../../../include -I../../../../include/QtHelp -I.moc/release-shared -o .obj/release-shared/moc_helpgenerator.o .moc/release-shared/moc_helpgenerator.cpp
building of '/nix/store/9p5kqp609z2pchhxbnldzyiramb21ygj-qt-4.8.7.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/xyn446vf5y5kn0mnh1i5y8fsd0s153hn-meo-20121113.drv': 2 dependencies couldn't be built
error: build of '/nix/store/xyn446vf5y5kn0mnh1i5y8fsd0s153hn-meo-20121113.drv' failed
```
