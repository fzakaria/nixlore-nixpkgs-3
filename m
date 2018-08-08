From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qsampler: 0.5.1 -> 0.5.2
Date: Wed, 08 Aug 2018 10:54:45 +0000
Message-ID: <44707.c411366788@nixpkgs.nixlore.dev>
In-Reply-To: <44707@nixpkgs.nixlore.dev>
References: <44707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44707#issuecomment-411366788
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44707&attempt_id=a5d57884-0b91-4cec-bc9b-a566bac790b5)

Attempted: qsampler

Partial log (click to expand)
```
make[1]: *** [Makefile:103: sub-designer-make_first] Error 2
make[1]: *** Waiting for unfinished jobs....
g++ -Wl,--gc-sections -Wl,-O1 -Wl,--enable-new-dtags -Wl,-z,origin -Wl,-rpath,\$ORIGIN/../../6yk9ifydaarnwbplfn5hd5s35h4lqi0j-qtbase-5.11.1/lib -o ../../../bin/assistant .obj/fontpanel.o .obj/aboutdialog.o .obj/bookmarkdialog.o .obj/bookmarkfiltermodel.o .obj/bookmarkitem.o .obj/bookmarkmanager.o .obj/bookmarkmanagerwidget.o .obj/bookmarkmodel.o .obj/centralwidget.o .obj/cmdlineparser.o .obj/contentwindow.o .obj/findwidget.o .obj/filternamedialog.o .obj/helpenginewrapper.o .obj/helpbrowsersupport.o .obj/helpviewer.o .obj/indexwindow.o .obj/main.o .obj/mainwindow.o .obj/preferencesdialog.o .obj/qtdocinstaller.o .obj/remotecontrol.o .obj/searchwidget.o .obj/topicchooser.o .obj/xbelsupport.o .obj/collectionconfiguration.o .obj/openpagesmodel.o .obj/globalactions.o .obj/openpageswidget.o .obj/openpagesmanager.o .obj/openpagesswitcher.o .obj/helpviewer_qtb.o .obj/stdinlistener.o .obj/qrc_assistant.o .obj/qrc_assistant_images.o .obj/moc_fontpanel.o .obj/moc_aboutdialog.o .obj/moc_bookmarkdialog.o .obj/moc_bookmarkfiltermodel.o .obj/moc_bookmarkmanager.o .obj/moc_bookmarkmanagerwidget.o .obj/moc_bookmarkmodel.o .obj/moc_centralwidget.o .obj/moc_contentwindow.o .obj/moc_findwidget.o .obj/moc_filternamedialog.o .obj/moc_helpenginewrapper.o .obj/moc_helpviewer.o .obj/moc_helpviewer_p.o .obj/moc_indexwindow.o .obj/moc_mainwindow.o .obj/moc_preferencesdialog.o .obj/moc_qtdocinstaller.o .obj/moc_remotecontrol.o .obj/moc_searchwidget.o .obj/moc_topicchooser.o .obj/moc_openpagesmodel.o .obj/moc_globalactions.o .obj/moc_openpageswidget.o .obj/moc_openpagesmanager.o .obj/moc_openpagesswitcher.o .obj/moc_stdinlistener.o   -L/nix/store/fi4bd0mxpb6y22kgdm2jz0299g3b5zgv-libGL-1.0.0/lib -L/build/qttools-everywhere-src-5.11.1/lib -lQt5Help -L/nix/store/6yk9ifydaarnwbplfn5hd5s35h4lqi0j-qtbase-5.11.1/lib -L/lib -lQt5PrintSupport -lQt5Widgets -lQt5Gui -lQt5Network -lQt5Sql -lQt5Core -L/nix/store/h6sggjn8j5lwij3v7g3ppy6gvwsf2kfk-libglvnd-1.0.0/lib -lGL -lpthread
make[3]: Leaving directory '/build/qttools-everywhere-src-5.11.1/src/assistant/assistant'
make[2]: Leaving directory '/build/qttools-everywhere-src-5.11.1/src/assistant'
make[1]: Leaving directory '/build/qttools-everywhere-src-5.11.1/src'
make: *** [Makefile:47: sub-src-make_first] Error 2
builder for '/nix/store/1fdhzvm1188f2sckjhwwiw6kiwm3ppi7-qttools-5.11.1.drv' failed with exit code 2
cannot build derivation '/nix/store/7zb29cl778s4ph1dfr3rlxza4xigbcrq-qsampler-0.5.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/7zb29cl778s4ph1dfr3rlxza4xigbcrq-qsampler-0.5.2.drv' failed
```
