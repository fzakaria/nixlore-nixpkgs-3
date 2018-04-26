From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cgal: 4.11.1 -> 4.12
Date: Thu, 26 Apr 2018 20:56:11 +0000
Message-ID: <39554.c384786260@nixpkgs.nixlore.dev>
In-Reply-To: <39554@nixpkgs.nixlore.dev>
References: <39554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39554#issuecomment-384786260
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39554&attempt_id=097e49db-26c2-47ec-80b9-3a7ac0418f06)

Attempted: openscad

Partial log (click to expand)
```
g++ -c -pipe -O2 -D_REENTRANT -Wall -W -fPIC -DQT_NO_DEBUG -DQT_PLUGIN -DQT_WEBKIT_LIB -DQT_SCRIPT_LIB -DQT_XML_LIB -DQT_GUI_LIB -DQT_CORE_LIB -DQDESIGNER_EXPORT_WIDGETS -D_LARGEFILE64_SOURCE -D_LARGEFILE_SOURCE -DQT_SHARED -I../../../../../mkspecs/linux-g++ -I. -I../../../../../include/QtDesigner -I../../../../../include/QtCore -I../../../../../include/QtGui -I../../../../../include/QtXml -I../../../../../include/QtScript -I../../../../../include/QtWebKit -I../../../../../include -I.moc/release-shared -o .obj/release-shared/qwebview_plugin.o qwebview_plugin.cpp
/build/qt-everywhere-opensource-src-4.8.7/bin/moc -DQT_NO_DEBUG -DQT_PLUGIN -DQT_WEBKIT_LIB -DQT_SCRIPT_LIB -DQT_XML_LIB -DQT_GUI_LIB -DQT_CORE_LIB -DQDESIGNER_EXPORT_WIDGETS -D_LARGEFILE64_SOURCE -D_LARGEFILE_SOURCE -DQT_SHARED -I../../../../../mkspecs/linux-g++ -I. -I../../../../../include/QtDesigner -I../../../../../include/QtCore -I../../../../../include/QtGui -I../../../../../include/QtXml -I../../../../../include/QtScript -I../../../../../include/QtWebKit -I../../../../../include -I.moc/release-shared qwebview_plugin.h -o .moc/release-shared/moc_qwebview_plugin.cpp
/build/qt-everywhere-opensource-src-4.8.7/bin/rcc -name qwebview_plugin qwebview_plugin.qrc -o .rcc/release-shared/qrc_qwebview_plugin.cpp
g++ -c -pipe -O2 -D_REENTRANT -Wall -W -fPIC -DQT_NO_DEBUG -DQT_PLUGIN -DQT_WEBKIT_LIB -DQT_SCRIPT_LIB -DQT_XML_LIB -DQT_GUI_LIB -DQT_CORE_LIB -DQDESIGNER_EXPORT_WIDGETS -D_LARGEFILE64_SOURCE -D_LARGEFILE_SOURCE -DQT_SHARED -I../../../../../mkspecs/linux-g++ -I. -I../../../../../include/QtDesigner -I../../../../../include/QtCore -I../../../../../include/QtGui -I../../../../../include/QtXml -I../../../../../include/QtScript -I../../../../../include/QtWebKit -I../../../../../include -I.moc/release-shared -o .obj/release-shared/qrc_qwebview_plugin.o .rcc/release-shared/qrc_qwebview_plugin.cpp
g++ -c -pipe -O2 -D_REENTRANT -Wall -W -fPIC -DQT_NO_DEBUG -DQT_PLUGIN -DQT_WEBKIT_LIB -DQT_SCRIPT_LIB -DQT_XML_LIB -DQT_GUI_LIB -DQT_CORE_LIB -DQDESIGNER_EXPORT_WIDGETS -D_LARGEFILE64_SOURCE -D_LARGEFILE_SOURCE -DQT_SHARED -I../../../../../mkspecs/linux-g++ -I. -I../../../../../include/QtDesigner -I../../../../../include/QtCore -I../../../../../include/QtGui -I../../../../../include/QtXml -I../../../../../include/QtScript -I../../../../../include/QtWebKit -I../../../../../include -I.moc/release-shared -o .obj/release-shared/moc_qwebview_plugin.o .moc/release-shared/moc_qwebview_plugin.cpp
building of '/nix/store/b1hxi1y58zaznwv2db31854n3hpqkj2d-qt-4.8.7.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/gl7br2hjdfqhcdqzj8158fmb65v01mw7-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/a4nlrgmgfbd67ckzqbygbdqwgn42kgx8-qscintilla-qt4-2.10.3.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/p1swwxhikl7qj4kq6pyj3zgy9f7839g6-openscad-2015.03-3.drv': 3 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/p1swwxhikl7qj4kq6pyj3zgy9f7839g6-openscad-2015.03-3.drv' failed
```
