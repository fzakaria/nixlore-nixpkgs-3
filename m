From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kid3: 3.6.0 -> 3.6.1
Date: Thu, 26 Apr 2018 13:19:47 +0000
Message-ID: <39544.c384638113@nixpkgs.nixlore.dev>
In-Reply-To: <39544@nixpkgs.nixlore.dev>
References: <39544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39544#issuecomment-384638113
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39544&attempt_id=a8b7cd96-5d69-4e0a-84f8-2b61e3db4c94)

Attempted: kid3

Partial log (click to expand)
```
g++ -c -pipe -O2 -D_REENTRANT -Wall -W -fPIC -DQT_NO_DEBUG -DQT_PLUGIN -DQT_SCRIPT_LIB -DQT_QT3SUPPORT_LIB -DQT3_SUPPORT -DQT_XML_LIB -DQT_GUI_LIB -DQT_CORE_LIB -DQDESIGNER_EXPORT_WIDGETS -D_LARGEFILE64_SOURCE -D_LARGEFILE_SOURCE -DQT_SHARED -I../../../../../mkspecs/linux-g++ -I. -I../../../../../include/QtDesigner -I../../../../../include/QtCore -I../../../../../include/QtGui -I../../../../../include/QtXml -I../../../../../include/Qt3Support -I../../../../../include/QtScript -I../../../../../include -I. -Iq3iconview -Iq3listview -Iq3mainwindow -Iq3toolbar -Iq3widgetstack -Iq3wizard -Iq3listbox -Iq3table -Iq3textedit -Iq3widgets -I.moc/release-shared -o .obj/release-shared/moc_q3toolbar_plugin.o .moc/release-shared/moc_q3toolbar_plugin.cpp
g++ -c -pipe -O2 -D_REENTRANT -Wall -W -fPIC -DQT_NO_DEBUG -DQT_PLUGIN -DQT_SCRIPT_LIB -DQT_QT3SUPPORT_LIB -DQT3_SUPPORT -DQT_XML_LIB -DQT_GUI_LIB -DQT_CORE_LIB -DQDESIGNER_EXPORT_WIDGETS -D_LARGEFILE64_SOURCE -D_LARGEFILE_SOURCE -DQT_SHARED -I../../../../../mkspecs/linux-g++ -I. -I../../../../../include/QtDesigner -I../../../../../include/QtCore -I../../../../../include/QtGui -I../../../../../include/QtXml -I../../../../../include/Qt3Support -I../../../../../include/QtScript -I../../../../../include -I. -Iq3iconview -Iq3listview -Iq3mainwindow -Iq3toolbar -Iq3widgetstack -Iq3wizard -Iq3listbox -Iq3table -Iq3textedit -Iq3widgets -I.moc/release-shared -o .obj/release-shared/moc_q3widgetstack_plugin.o .moc/release-shared/moc_q3widgetstack_plugin.cpp
g++ -c -pipe -O2 -D_REENTRANT -Wall -W -fPIC -DQT_NO_DEBUG -DQT_PLUGIN -DQT_SCRIPT_LIB -DQT_QT3SUPPORT_LIB -DQT3_SUPPORT -DQT_XML_LIB -DQT_GUI_LIB -DQT_CORE_LIB -DQDESIGNER_EXPORT_WIDGETS -D_LARGEFILE64_SOURCE -D_LARGEFILE_SOURCE -DQT_SHARED -I../../../../../mkspecs/linux-g++ -I. -I../../../../../include/QtDesigner -I../../../../../include/QtCore -I../../../../../include/QtGui -I../../../../../include/QtXml -I../../../../../include/Qt3Support -I../../../../../include/QtScript -I../../../../../include -I. -Iq3iconview -Iq3listview -Iq3mainwindow -Iq3toolbar -Iq3widgetstack -Iq3wizard -Iq3listbox -Iq3table -Iq3textedit -Iq3widgets -I.moc/release-shared -o .obj/release-shared/moc_q3wizard_plugin.o .moc/release-shared/moc_q3wizard_plugin.cpp
g++ -c -pipe -O2 -D_REENTRANT -Wall -W -fPIC -DQT_NO_DEBUG -DQT_PLUGIN -DQT_SCRIPT_LIB -DQT_QT3SUPPORT_LIB -DQT3_SUPPORT -DQT_XML_LIB -DQT_GUI_LIB -DQT_CORE_LIB -DQDESIGNER_EXPORT_WIDGETS -D_LARGEFILE64_SOURCE -D_LARGEFILE_SOURCE -DQT_SHARED -I../../../../../mkspecs/linux-g++ -I. -I../../../../../include/QtDesigner -I../../../../../include/QtCore -I../../../../../include/QtGui -I../../../../../include/QtXml -I../../../../../include/Qt3Support -I../../../../../include/QtScript -I../../../../../include -I. -Iq3iconview -Iq3listview -Iq3mainwindow -Iq3toolbar -Iq3widgetstack -Iq3wizard -Iq3listbox -Iq3table -Iq3textedit -Iq3widgets -I.moc/release-shared -o .obj/release-shared/moc_qdesigner_q3widgetstack_p.o .moc/release-shared/moc_qdesigner_q3widgetstack_p.cpp
g++ -c -pipe -O2 -D_REENTRANT -Wall -W -fPIC -DQT_NO_DEBUG -DQT_PLUGIN -DQT_SCRIPT_LIB -DQT_QT3SUPPORT_LIB -DQT3_SUPPORT -DQT_XML_LIB -DQT_GUI_LIB -DQT_CORE_LIB -DQDESIGNER_EXPORT_WIDGETS -D_LARGEFILE64_SOURCE -D_LARGEFILE_SOURCE -DQT_SHARED -I../../../../../mkspecs/linux-g++ -I. -I../../../../../include/QtDesigner -I../../../../../include/QtCore -I../../../../../include/QtGui -I../../../../../include/QtXml -I../../../../../include/Qt3Support -I../../../../../include/QtScript -I../../../../../include -I. -Iq3iconview -Iq3listview -Iq3mainwindow -Iq3toolbar -Iq3widgetstack -Iq3wizard -Iq3listbox -Iq3table -Iq3textedit -Iq3widgets -I.moc/release-shared -o .obj/release-shared/moc_q3wizard_container.o .moc/release-shared/moc_q3wizard_container.cpp
building of '/nix/store/b1hxi1y58zaznwv2db31854n3hpqkj2d-qt-4.8.7.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/jsajf73bdh5900zami9kjayfn0ajc67f-automoc4-0.9.88.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3a2641q5czis8pf45x7aqlr0mc71hzfk-phonon-qt4-4.9.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/8dljn94f7wc160yahzp6b8igfyw872v1-kid3-3.6.1.drv': 3 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/8dljn94f7wc160yahzp6b8igfyw872v1-kid3-3.6.1.drv' failed
```
