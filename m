From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phonon-qt4: 4.9.1 -> 4.10.0
Date: Sun, 18 Mar 2018 15:14:18 +0000
Message-ID: <37318.c374007062@nixpkgs.nixlore.dev>
In-Reply-To: <37318@nixpkgs.nixlore.dev>
References: <37318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37318#issuecomment-374007062
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37318&attempt_id=12342de9-e1d1-45df-957c-b7cdbbbebf9b)

Attempted: phonon

Partial log (click to expand)
```
g++ -c -pipe -O2 -fvisibility=hidden -fvisibility-inlines-hidden -Wall -W -D_REENTRANT -fPIC -DQT_SHARED -DQHELP_LIB -DQT_CLUCENE_SUPPORT -DQT_NO_CAST_TO_ASCII -DQT3_SUPPORT -DQT_MOC_COMPAT -DQT_USE_QSTRINGBUILDER -DQT_NO_DEBUG -DQT_SQL_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -D_LARGEFILE64_SOURCE -D_LARGEFILE_SOURCE -I../../../mkspecs/linux-g++ -I. -I../../../include/QtCore -I../../../include/QtNetwork -I../../../include/QtGui -I../../../include/QtSql -I../../../include -I../../../include/QtHelp -I.rcc/release-shared -I.moc/release-shared -o .obj/release-shared/qhelpsearchengine.o qhelpsearchengine.cpp
g++ -c -pipe -O2 -fvisibility=hidden -fvisibility-inlines-hidden -Wall -W -D_REENTRANT -fPIC -DQT_SHARED -DQHELP_LIB -DQT_CLUCENE_SUPPORT -DQT_NO_CAST_TO_ASCII -DQT3_SUPPORT -DQT_MOC_COMPAT -DQT_USE_QSTRINGBUILDER -DQT_NO_DEBUG -DQT_SQL_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -D_LARGEFILE64_SOURCE -D_LARGEFILE_SOURCE -I../../../mkspecs/linux-g++ -I. -I../../../include/QtCore -I../../../include/QtNetwork -I../../../include/QtGui -I../../../include/QtSql -I../../../include -I../../../include/QtHelp -I.rcc/release-shared -I.moc/release-shared -o .obj/release-shared/moc_qhelpsearchresultwidget.o .moc/release-shared/moc_qhelpsearchresultwidget.cpp
g++ -c -pipe -O2 -fvisibility=hidden -fvisibility-inlines-hidden -Wall -W -D_REENTRANT -fPIC -DQT_SHARED -DQHELP_LIB -DQT_CLUCENE_SUPPORT -DQT_NO_CAST_TO_ASCII -DQT3_SUPPORT -DQT_MOC_COMPAT -DQT_USE_QSTRINGBUILDER -DQT_NO_DEBUG -DQT_SQL_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -D_LARGEFILE64_SOURCE -D_LARGEFILE_SOURCE -I../../../mkspecs/linux-g++ -I. -I../../../include/QtCore -I../../../include/QtNetwork -I../../../include/QtGui -I../../../include/QtSql -I../../../include -I../../../include/QtHelp -I.rcc/release-shared -I.moc/release-shared -o .obj/release-shared/qhelpsearchquerywidget.o qhelpsearchquerywidget.cpp
g++ -c -pipe -O2 -fvisibility=hidden -fvisibility-inlines-hidden -Wall -W -D_REENTRANT -fPIC -DQT_SHARED -DQHELP_LIB -DQT_CLUCENE_SUPPORT -DQT_NO_CAST_TO_ASCII -DQT3_SUPPORT -DQT_MOC_COMPAT -DQT_USE_QSTRINGBUILDER -DQT_NO_DEBUG -DQT_SQL_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -D_LARGEFILE64_SOURCE -D_LARGEFILE_SOURCE -I../../../mkspecs/linux-g++ -I. -I../../../include/QtCore -I../../../include/QtNetwork -I../../../include/QtGui -I../../../include/QtSql -I../../../include -I../../../include/QtHelp -I.rcc/release-shared -I.moc/release-shared -o .obj/release-shared/moc_qhelpsearchquerywidget.o .moc/release-shared/moc_qhelpsearchquerywidget.cpp
g++ -c -pipe -O2 -fvisibility=hidden -fvisibility-inlines-hidden -Wall -W -D_REENTRANT -fPIC -DQT_SHARED -DQHELP_LIB -DQT_CLUCENE_SUPPORT -DQT_NO_CAST_TO_ASCII -DQT3_SUPPORT -DQT_MOC_COMPAT -DQT_USE_QSTRINGBUILDER -DQT_NO_DEBUG -DQT_SQL_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -D_LARGEFILE64_SOURCE -D_LARGEFILE_SOURCE -I../../../mkspecs/linux-g++ -I. -I../../../include/QtCore -I../../../include/QtNetwork -I../../../include/QtGui -I../../../include/QtSql -I../../../include -I../../../include/QtHelp -I.rcc/release-shared -I.moc/release-shared -o .obj/release-shared/moc_qhelpcontentwidget.o .moc/release-shared/moc_qhelpcontentwidget.cpp
g++ -c -pipe -O2 -fvisibility=hidden -fvisibility-inlines-hidden -Wall -W -D_REENTRANT -fPIC -DQT_SHARED -DQHELP_LIB -DQT_CLUCENE_SUPPORT -DQT_NO_CAST_TO_ASCII -DQT3_SUPPORT -DQT_MOC_COMPAT -DQT_USE_QSTRINGBUILDER -DQT_NO_DEBUG -DQT_SQL_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -D_LARGEFILE64_SOURCE -D_LARGEFILE_SOURCE -I../../../mkspecs/linux-g++ -I. -I../../../include/QtCore -I../../../include/QtNetwork -I../../../include/QtGui -I../../../include/QtSql -I../../../include -I../../../include/QtHelp -I.rcc/release-shared -I.moc/release-shared -o .obj/release-shared/moc_qhelpindexwidget.o .moc/release-shared/moc_qhelpindexwidget.cpp
g++ -c -pipe -O2 -fvisibility=hidden -fvisibility-inlines-hidden -Wall -W -D_REENTRANT -fPIC -DQT_SHARED -DQHELP_LIB -DQT_CLUCENE_SUPPORT -DQT_NO_CAST_TO_ASCII -DQT3_SUPPORT -DQT_MOC_COMPAT -DQT_USE_QSTRINGBUILDER -DQT_NO_DEBUG -DQT_SQL_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -D_LARGEFILE64_SOURCE -D_LARGEFILE_SOURCE -I../../../mkspecs/linux-g++ -I. -I../../../include/QtCore -I../../../include/QtNetwork -I../../../include/QtGui -I../../../include/QtSql -I../../../include -I../../../include/QtHelp -I.rcc/release-shared -I.moc/release-shared -o .obj/release-shared/qhelpsearchresultwidget.o qhelpsearchresultwidget.cpp
building of '/nix/store/wqr0rl0k4bf3vllwbka26bqzc7yq7aaj-qt-4.8.7.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/i5ymj2wzag69dq58f4b3a7m4jn84k1hh-phonon-qt4-4.10.0.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/i5ymj2wzag69dq58f4b3a7m4jn84k1hh-phonon-qt4-4.10.0.drv' failed
```
