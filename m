From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picard: 1.4 -> 1.4.2
Date: Wed, 28 Feb 2018 12:32:24 +0000
Message-ID: <35962.c369225419@nixpkgs.nixlore.dev>
In-Reply-To: <35962@nixpkgs.nixlore.dev>
References: <35962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35962#issuecomment-369225419
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35962&attempt_id=bbcfd619-ae59-424f-aef6-9408f0dede2a)

Partial log (click to expand)
```
g++ -c -pipe -O2 -Wall -W -D_REENTRANT -DQT_NO_DEBUG -DQT_WEBKIT_LIB -DQT_SQL_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -D_LARGEFILE64_SOURCE -D_LARGEFILE_SOURCE -DQT_SHARED -I../../../../mkspecs/linux-g++ -I. -I../../../../include/QtCore -I../../../../include/QtNetwork -I../../../../include/QtGui -I../../../../include/QtSql -I../../../../include/QtWebKit -I../../../../include -I../../../../include/QtHelp -I../../../shared/fontpanel -I. -I.moc/release-shared -I.uic/release-shared -o .obj/release-shared/moc_searchwidget.o .moc/release-shared/moc_searchwidget.cpp
g++ -c -pipe -O2 -Wall -W -D_REENTRANT -DQT_NO_DEBUG -DQT_WEBKIT_LIB -DQT_SQL_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -D_LARGEFILE64_SOURCE -D_LARGEFILE_SOURCE -DQT_SHARED -I../../../../mkspecs/linux-g++ -I. -I../../../../include/QtCore -I../../../../include/QtNetwork -I../../../../include/QtGui -I../../../../include/QtSql -I../../../../include/QtWebKit -I../../../../include -I../../../../include/QtHelp -I../../../shared/fontpanel -I. -I.moc/release-shared -I.uic/release-shared -o .obj/release-shared/moc_contentwindow.o .moc/release-shared/moc_contentwindow.cpp
g++ -c -pipe -O2 -Wall -W -D_REENTRANT -DQT_NO_DEBUG -DQT_WEBKIT_LIB -DQT_SQL_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -D_LARGEFILE64_SOURCE -D_LARGEFILE_SOURCE -DQT_SHARED -I../../../../mkspecs/linux-g++ -I. -I../../../../include/QtCore -I../../../../include/QtNetwork -I../../../../include/QtGui -I../../../../include/QtSql -I../../../../include/QtWebKit -I../../../../include -I../../../../include/QtHelp -I../../../shared/fontpanel -I. -I.moc/release-shared -I.uic/release-shared -o .obj/release-shared/moc_bookmarkmanagerwidget.o .moc/release-shared/moc_bookmarkmanagerwidget.cpp
g++ -c -pipe -O2 -Wall -W -D_REENTRANT -DQT_NO_DEBUG -DQT_WEBKIT_LIB -DQT_SQL_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -D_LARGEFILE64_SOURCE -D_LARGEFILE_SOURCE -DQT_SHARED -I../../../../mkspecs/linux-g++ -I. -I../../../../include/QtCore -I../../../../include/QtNetwork -I../../../../include/QtGui -I../../../../include/QtSql -I../../../../include/QtWebKit -I../../../../include -I../../../../include/QtHelp -I../../../shared/fontpanel -I. -I.moc/release-shared -I.uic/release-shared -o .obj/release-shared/moc_helpviewer_p.o .moc/release-shared/moc_helpviewer_p.cpp
g++ -c -pipe -O2 -Wall -W -D_REENTRANT -DQT_NO_DEBUG -DQT_WEBKIT_LIB -DQT_SQL_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -D_LARGEFILE64_SOURCE -D_LARGEFILE_SOURCE -DQT_SHARED -I../../../../mkspecs/linux-g++ -I. -I../../../../include/QtCore -I../../../../include/QtNetwork -I../../../../include/QtGui -I../../../../include/QtSql -I../../../../include/QtWebKit -I../../../../include -I../../../../include/QtHelp -I../../../shared/fontpanel -I. -I.moc/release-shared -I.uic/release-shared -o .obj/release-shared/moc_helpviewer.o .moc/release-shared/moc_helpviewer.cpp
g++ -c -pipe -O2 -Wall -W -D_REENTRANT -DQT_NO_DEBUG -DQT_WEBKIT_LIB -DQT_SQL_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -D_LARGEFILE64_SOURCE -D_LARGEFILE_SOURCE -DQT_SHARED -I../../../../mkspecs/linux-g++ -I. -I../../../../include/QtCore -I../../../../include/QtNetwork -I../../../../include/QtGui -I../../../../include/QtSql -I../../../../include/QtWebKit -I../../../../include -I../../../../include/QtHelp -I../../../shared/fontpanel -I. -I.moc/release-shared -I.uic/release-shared -o .obj/release-shared/moc_preferencesdialog.o .moc/release-shared/moc_preferencesdialog.cpp
building of '/nix/store/jhaci0v6fv76kis3gyapqnphvc7vrnm7-qt-4.8.7.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/3x7qz33l0814hy1a09a0g8fdq0q14bw8-python2.7-PyQt-x11-gpl-4.12.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/0iq5dqik68c6iahxvaszhrh6b2q7b1cq-picard-1.4.2.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/0iq5dqik68c6iahxvaszhrh6b2q7b1cq-picard-1.4.2.drv' failed
```
