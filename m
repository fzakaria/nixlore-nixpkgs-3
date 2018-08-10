From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] namecoin: fix build
Date: Fri, 10 Aug 2018 14:15:12 +0000
Message-ID: <44871.c412095381@nixpkgs.nixlore.dev>
In-Reply-To: <44871@nixpkgs.nixlore.dev>
References: <44871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44871#issuecomment-412095381
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44871&attempt_id=5cefad74-b4ec-427a-a34a-b3baac96828c)

Attempted: altcoins.namecoin, altcoins.namecoind

Partial log (click to expand)
```
make[5]: Entering directory '/build/qt-everywhere-opensource-src-4.8.7/tools/assistant/tools/qhelpgenerator'
make[5]: 'Makefile' is up to date.
make[5]: Leaving directory '/build/qt-everywhere-opensource-src-4.8.7/tools/assistant/tools/qhelpgenerator'
g++ -c -pipe -O2 -Wall -W -D_REENTRANT -DQT_NO_DEBUG -DQT_SQL_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -D_LARGEFILE64_SOURCE -D_LARGEFILE_SOURCE -DQT_SHARED -I../../../../mkspecs/linux-g++ -I. -I../../../../include/QtCore -I../../../../include/QtNetwork -I../../../../include/QtGui -I../../../../include/QtSql -I../../../../include -I../../../../include/QtHelp -I.moc/release-shared -o .obj/release-shared/helpgenerator.o ../shared/helpgenerator.cpp
g++ -c -pipe -O2 -Wall -W -D_REENTRANT -DQT_NO_DEBUG -DQT_SQL_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -D_LARGEFILE64_SOURCE -D_LARGEFILE_SOURCE -DQT_SHARED -I../../../../mkspecs/linux-g++ -I. -I../../../../include/QtCore -I../../../../include/QtNetwork -I../../../../include/QtGui -I../../../../include/QtSql -I../../../../include -I../../../../include/QtHelp -I.moc/release-shared -o .obj/release-shared/main.o main.cpp
/build/qt-everywhere-opensource-src-4.8.7/bin/moc -DQT_NO_DEBUG -DQT_SQL_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -D_LARGEFILE64_SOURCE -D_LARGEFILE_SOURCE -DQT_SHARED -I../../../../mkspecs/linux-g++ -I. -I../../../../include/QtCore -I../../../../include/QtNetwork -I../../../../include/QtGui -I../../../../include/QtSql -I../../../../include -I../../../../include/QtHelp -I.moc/release-shared ../shared/helpgenerator.h -o .moc/release-shared/moc_helpgenerator.cpp
g++ -c -pipe -O2 -Wall -W -D_REENTRANT -DQT_NO_DEBUG -DQT_SQL_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -D_LARGEFILE64_SOURCE -D_LARGEFILE_SOURCE -DQT_SHARED -I../../../../mkspecs/linux-g++ -I. -I../../../../include/QtCore -I../../../../include/QtNetwork -I../../../../include/QtGui -I../../../../include/QtSql -I../../../../include -I../../../../include/QtHelp -I.moc/release-shared -o .obj/release-shared/moc_helpgenerator.o .moc/release-shared/moc_helpgenerator.cpp
building of '/nix/store/jcb2dwd7v2696v41i99g6l077s7r5qb3-qt-4.8.7.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/cg0kg3b6n9brm56fb50wg4g3j4bsmwwn-namecoin-nc0.15.99-name-tab-beta2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/cg0kg3b6n9brm56fb50wg4g3j4bsmwwn-namecoin-nc0.15.99-name-tab-beta2.drv' failed
```
