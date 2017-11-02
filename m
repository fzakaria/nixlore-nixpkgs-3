From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] lxqt: 0.11.1 -> 0.12.0
Date: Thu, 02 Nov 2017 08:34:38 +0000
Message-ID: <31115.c341351448@nixpkgs.nixlore.dev>
In-Reply-To: <31115@nixpkgs.nixlore.dev>
References: <31115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31115#issuecomment-341351448
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing at:
```
In file included from /build/source/src/vm_viewer/qterminal/termwidgetholder.h:5:0,
                 from /build/source/src/vm_viewer/qterminal/term_mainwindow.h:7,
                 from /build/source/src/vm_viewer/lxc/lxc_viewer.h:5,
                 from /build/source/src/mainwindow.h:22,
                 from /build/source/src/main.cpp:1:
/build/source/src/vm_viewer/qterminal/termwidget.h:4:25: fatal error: qtermwidget.h: No such file or directory
 #include <qtermwidget.h>
                         ^
compilation terminated.
make[2]: *** [CMakeFiles/qt5-virt-manager.dir/build.make:2369: CMakeFiles/qt5-virt-manager.dir/src/main.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:105: CMakeFiles/qt5-virt-manager.dir/all] Error 2
make: *** [Makefile:130: all] Error 2
builder for '/nix/store/zln6cyr629byj0q3yxgag0iisr1s5rq9-virt-manager-qt-0.45.75.drv' failed with exit code 2
```
