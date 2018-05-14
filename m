From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtchan: init at v0.100
Date: Mon, 14 May 2018 23:13:32 +0000
Message-ID: <40471.c388991926@nixpkgs.nixlore.dev>
In-Reply-To: <40471@nixpkgs.nixlore.dev>
References: <40471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40471#issuecomment-388991926
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40471&attempt_id=c0ec16b5-8a38-4e3a-9470-712eee60422d)

Attempted: qtchan

Partial log (click to expand)
```
clang++ -c -pipe -stdlib=libc++ -O2 -O3 -std=gnu++11 -Wall -W -fPIC -DQT_USE_QSTRINGBUILDER -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I. -I/nix/store/qmf7d3n7plnra1p06bxqk7cnyhc31xhn-qtbase-5.10.1/lib/QtWidgets.framework/Headers -I/nix/store/qmf7d3n7plnra1p06bxqk7cnyhc31xhn-qtbase-5.10.1/lib/QtGui.framework/Headers -I/nix/store/qmf7d3n7plnra1p06bxqk7cnyhc31xhn-qtbase-5.10.1/lib/QtNetwork.framework/Headers -I/nix/store/qmf7d3n7plnra1p06bxqk7cnyhc31xhn-qtbase-5.10.1/lib/QtCore.framework/Headers -I. -I/nix/store/vdp3s0zdxah8lrhxhb7sjgkdv32zvdf2-apple-framework-OpenGL/Library/Frameworks/OpenGL.framework/Headers -I/nix/store/xxay5i35wkar2r4l5s2nda2gr1yi5mgp-apple-framework-AGL/Library/Frameworks/AGL.framework/Headers -I. -I/nix/store/5q2jpmnkwlar45c00li5360skzwfj86q-qtbase-5.10.1-dev/mkspecs/macx-clang -F/nix/store/qmf7d3n7plnra1p06bxqk7cnyhc31xhn-qtbase-5.10.1/lib -o moc_treeview.o moc_treeview.cpp
clang++ -c -pipe -stdlib=libc++ -O2 -O3 -std=gnu++11 -Wall -W -fPIC -DQT_USE_QSTRINGBUILDER -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I. -I/nix/store/qmf7d3n7plnra1p06bxqk7cnyhc31xhn-qtbase-5.10.1/lib/QtWidgets.framework/Headers -I/nix/store/qmf7d3n7plnra1p06bxqk7cnyhc31xhn-qtbase-5.10.1/lib/QtGui.framework/Headers -I/nix/store/qmf7d3n7plnra1p06bxqk7cnyhc31xhn-qtbase-5.10.1/lib/QtNetwork.framework/Headers -I/nix/store/qmf7d3n7plnra1p06bxqk7cnyhc31xhn-qtbase-5.10.1/lib/QtCore.framework/Headers -I. -I/nix/store/vdp3s0zdxah8lrhxhb7sjgkdv32zvdf2-apple-framework-OpenGL/Library/Frameworks/OpenGL.framework/Headers -I/nix/store/xxay5i35wkar2r4l5s2nda2gr1yi5mgp-apple-framework-AGL/Library/Frameworks/AGL.framework/Headers -I. -I/nix/store/5q2jpmnkwlar45c00li5360skzwfj86q-qtbase-5.10.1-dev/mkspecs/macx-clang -F/nix/store/qmf7d3n7plnra1p06bxqk7cnyhc31xhn-qtbase-5.10.1/lib -o moc_notificationview.o moc_notificationview.cpp
clang++ -c -pipe -stdlib=libc++ -O2 -O3 -std=gnu++11 -Wall -W -fPIC -DQT_USE_QSTRINGBUILDER -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I. -I/nix/store/qmf7d3n7plnra1p06bxqk7cnyhc31xhn-qtbase-5.10.1/lib/QtWidgets.framework/Headers -I/nix/store/qmf7d3n7plnra1p06bxqk7cnyhc31xhn-qtbase-5.10.1/lib/QtGui.framework/Headers -I/nix/store/qmf7d3n7plnra1p06bxqk7cnyhc31xhn-qtbase-5.10.1/lib/QtNetwork.framework/Headers -I/nix/store/qmf7d3n7plnra1p06bxqk7cnyhc31xhn-qtbase-5.10.1/lib/QtCore.framework/Headers -I. -I/nix/store/vdp3s0zdxah8lrhxhb7sjgkdv32zvdf2-apple-framework-OpenGL/Library/Frameworks/OpenGL.framework/Headers -I/nix/store/xxay5i35wkar2r4l5s2nda2gr1yi5mgp-apple-framework-AGL/Library/Frameworks/AGL.framework/Headers -I. -I/nix/store/5q2jpmnkwlar45c00li5360skzwfj86q-qtbase-5.10.1-dev/mkspecs/macx-clang -F/nix/store/qmf7d3n7plnra1p06bxqk7cnyhc31xhn-qtbase-5.10.1/lib -o moc_archivetab.o moc_archivetab.cpp
clang++ -c -pipe -stdlib=libc++ -O2 -O3 -std=gnu++11 -Wall -W -fPIC -DQT_USE_QSTRINGBUILDER -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I. -I/nix/store/qmf7d3n7plnra1p06bxqk7cnyhc31xhn-qtbase-5.10.1/lib/QtWidgets.framework/Headers -I/nix/store/qmf7d3n7plnra1p06bxqk7cnyhc31xhn-qtbase-5.10.1/lib/QtGui.framework/Headers -I/nix/store/qmf7d3n7plnra1p06bxqk7cnyhc31xhn-qtbase-5.10.1/lib/QtNetwork.framework/Headers -I/nix/store/qmf7d3n7plnra1p06bxqk7cnyhc31xhn-qtbase-5.10.1/lib/QtCore.framework/Headers -I. -I/nix/store/vdp3s0zdxah8lrhxhb7sjgkdv32zvdf2-apple-framework-OpenGL/Library/Frameworks/OpenGL.framework/Headers -I/nix/store/xxay5i35wkar2r4l5s2nda2gr1yi5mgp-apple-framework-AGL/Library/Frameworks/AGL.framework/Headers -I. -I/nix/store/5q2jpmnkwlar45c00li5360skzwfj86q-qtbase-5.10.1-dev/mkspecs/macx-clang -F/nix/store/qmf7d3n7plnra1p06bxqk7cnyhc31xhn-qtbase-5.10.1/lib -o moc_threadformcontext.o moc_threadformcontext.cpp
clang++ -stdlib=libc++ -o qtchan.app/Contents/MacOS/qtchan main.o mainwindow.o threadform.o clickablelabel.o boardtab.o netcontroller.o threadtab.o post.o postform.o filter.o overlay.o threadtabhelper.o treemodel.o treeitem.o settings.o boardtabhelper.o captcha.o threadinfo.o chans.o you.o notificationtray.o treeview.o notificationview.o archivetab.o threadformcontext.o qrc_files.o moc_mainwindow.o moc_threadform.o moc_clickablelabel.o moc_boardtab.o moc_netcontroller.o moc_threadtab.o moc_postform.o moc_overlay.o moc_threadtabhelper.o moc_treeitem.o moc_treemodel.o moc_settings.o moc_boardtabhelper.o moc_captcha.o moc_threadinfo.o moc_notificationtray.o moc_treeview.o moc_notificationview.o moc_archivetab.o moc_threadformcontext.o   -F/nix/store/qmf7d3n7plnra1p06bxqk7cnyhc31xhn-qtbase-5.10.1/lib -framework QtWidgets -F/lib -framework QtGui -framework QtCore -framework DiskArbitration -framework IOKit -framework QtNetwork -framework OpenGL -framework AGL
ld: warning: directory not found for option '-F/lib'
installing
cp: cannot stat 'qtchan': No such file or directory
builder for '/nix/store/dkjgvdplv21h926znzm4h04pbfswvpb7-qtchan-0.100.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/dkjgvdplv21h926znzm4h04pbfswvpb7-qtchan-0.100.drv' failed
```
