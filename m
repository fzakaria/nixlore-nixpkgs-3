From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tortoisehg: 4.5 -> 4.5.2
Date: Wed, 21 Mar 2018 06:24:51 +0000
Message-ID: <37129.c374843538@nixpkgs.nixlore.dev>
In-Reply-To: <37129@nixpkgs.nixlore.dev>
References: <37129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37129#issuecomment-374843538
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37129&attempt_id=30fe8a04-5ba2-4a7f-9201-5b027af6a69a)

Attempted: tortoisehg

Partial log (click to expand)
```
make[3]: Leaving directory '/build/qt-everywhere-opensource-src-4.8.7/tools/qttracereplay'
/build/qt-everywhere-opensource-src-4.8.7/bin/moc -D_LARGEFILE64_SOURCE -D_LARGEFILE_SOURCE -DQT_NO_DEBUG -DQT_GUI_LIB -DQT_CORE_LIB -DQT_SHARED -I../../mkspecs/linux-g++ -I. -I../../include/QtCore -I../../include/QtGui -I../../include -I. -I../../src/3rdparty/harfbuzz/src -I.moc/release-shared main.cpp -o .moc/release-shared/main.moc
g++ -c -pipe -O2 -Wall -W -D_REENTRANT -D_LARGEFILE64_SOURCE -D_LARGEFILE_SOURCE -DQT_NO_DEBUG -DQT_GUI_LIB -DQT_CORE_LIB -DQT_SHARED -I../../mkspecs/linux-g++ -I. -I../../include/QtCore -I../../include/QtGui -I../../include -I. -I../../src/3rdparty/harfbuzz/src -I.moc/release-shared -o .obj/release-shared/main.o main.cpp
building of '/nix/store/3zk0pp1pfk1na4qfar9vwbhg3133db1z-qt-4.8.7.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/r2sqi73969pl9310wypqfrmj6gdrhx1v-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/f3cgqb7a8lf16kag5f7611ihv7iafm1n-python2.7-PyQt-x11-gpl-4.12.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5rrzmr58qx6lrxq394q7r7738spg44xd-qscintilla-qt4-2.9.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/8dfb81n9ry9g8ixqxm6zij8skwrd76if-python2.7-qscintilla-2.9.4.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/mfiibnsx458f2gg60mkf69aqb9ic97m7-tortoisehg-4.5.2.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/mfiibnsx458f2gg60mkf69aqb9ic97m7-tortoisehg-4.5.2.drv' failed
```
