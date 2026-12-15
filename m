From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_syncthingtray:_2.1.7_=E2=86=92_2.1.10?=
Date: Tue, 15 Dec 2026 13:42:34 +0000
Message-ID: <602766.c7736968776@nixpkgs.nixlore.dev>
In-Reply-To: <602766@nixpkgs.nixlore.dev>
References: <602766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602766#issuecomment-7736968776
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215134234.-qrX9xc6sG_KuAFv7RND7wScKy6F8Xygzenc6H_c-mw@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 602766`
Commit: `ba2256f037f3384f6b2d38f5a9e9a99f052fba1d`

---
### `x86_64-linux`

  ✅ 7 packages built:

- kdePackages.qtutilities (qt6Packages.qtutilities)
- kdePackages.qtforkawesome (qt6Packages.qtforkawesome)
- libsForQt5.qtutilities
- libsForQt5.qtforkawesome
- syncthingtray-minimal
- tageditor
- syncthingtray

---
### `aarch64-darwin`

  ❌ 2 packages failed to build:

- syncthingtray-minimal
- syncthingtray

  ✅ 5 packages built:

- kdePackages.qtutilities (qt6Packages.qtutilities)
- kdePackages.qtforkawesome (qt6Packages.qtforkawesome)
- libsForQt5.qtutilities
- libsForQt5.qtforkawesome
- tageditor

---

syncthingtray-minimal
<pre>make[2]: *** [syncthingwidgets/CMakeFiles/syncthingwidgets_wizard_tests.dir/build.make:103: syncthingwidgets/CMakeFiles/syncthingwidgets_wizard_tests.dir/tests/wizard.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:2168: syncthingwidgets/CMakeFiles/syncthingwidgets_wizard_tests.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 88%] Building CXX object syncthingwidgets/CMakeFiles/syncthingwidgets_basic_quick_tests.dir/tests/basicquicktests.cpp.o
[ 88%] Building CXX object syncthingwidgets/CMakeFiles/syncthingwidgets_basic_quick_tests.dir/syncthingwidgets_basic_quick_tests_autogen/mocs_compilation.cpp.o
[ 89%] Linking CXX executable syncthingwidgets_basic_quick_tests
ld: warning: dylib (/nix/store/2hawhgbfv2rv91ivf43whkhqvq21ixmq-qtbase-6.12.1/lib/QtConcurrent.framework/Versions/A/QtConcurrent) was built for newer macOS version (14.4) than being linked (14.0)
ld: warning: dylib (/nix/store/2hawhgbfv2rv91ivf43whkhqvq21ixmq-qtbase-6.12.1/lib/QtNetwork.framework/Versions/A/QtNetwork) was built for newer macOS version (14.4) than being linked (14.0)
ld: warning: dylib (/nix/store/2hawhgbfv2rv91ivf43whkhqvq21ixmq-qtbase-6.12.1/lib/QtCore.framework/Versions/A/QtCore) was built for newer macOS version (14.4) than being linked (14.0)
ld: warning: dylib (/nix/store/2hawhgbfv2rv91ivf43whkhqvq21ixmq-qtbase-6.12.1/lib/QtWidgets.framework/Versions/A/QtWidgets) was built for newer macOS version (14.4) than being linked (14.0)
ld: warning: dylib (/nix/store/2hawhgbfv2rv91ivf43whkhqvq21ixmq-qtbase-6.12.1/lib/QtGui.framework/Versions/A/QtGui) was built for newer macOS version (14.4) than being linked (14.0)
ld: warning: dylib (/nix/store/2hawhgbfv2rv91ivf43whkhqvq21ixmq-qtbase-6.12.1/lib/QtCore.framework/Versions/A/QtCore) was built for newer macOS version (14.4) than being linked (14.0)
ld: warning: dylib (/nix/store/2hawhgbfv2rv91ivf43whkhqvq21ixmq-qtbase-6.12.1/lib/QtWidgets.framework/Versions/A/QtWidgets) was built for newer macOS version (14.4) than being linked (14.0)
ld: warning: dylib (/nix/store/2hawhgbfv2rv91ivf43whkhqvq21ixmq-qtbase-6.12.1/lib/QtGui.framework/Versions/A/QtGui) was built for newer macOS version (14.4) than being linked (14.0)
ld: warning: dylib (/nix/store/2hawhgbfv2rv91ivf43whkhqvq21ixmq-qtbase-6.12.1/lib/QtTest.framework/Versions/A/QtTest) was built for newer macOS version (14.4) than being linked (14.0)
ld: warning: dylib (/nix/store/2hawhgbfv2rv91ivf43whkhqvq21ixmq-qtbase-6.12.1/lib/QtOpenGL.framework/Versions/A/QtOpenGL) was built for newer macOS version (14.4) than being linked (14.0)
ld: warning: dylib (/nix/store/2hawhgbfv2rv91ivf43whkhqvq21ixmq-qtbase-6.12.1/lib/QtNetwork.framework/Versions/A/QtNetwork) was built for newer macOS version (14.4) than being linked (14.0)
ld: warning: dylib (/nix/store/2hawhgbfv2rv91ivf43whkhqvq21ixmq-qtbase-6.12.1/lib/QtCore.framework/Versions/A/QtCore) was built for newer macOS version (14.4) than being linked (14.0)
[ 89%] Built target syncthingwidgets_basic_quick_tests
make: *** [Makefile:149: all] Error 2</pre>

syncthingtray
<pre>1 error generated.
make[2]: *** [syncthingwidgets/CMakeFiles/syncthingwidgets_wizard_tests.dir/build.make:103: syncthingwidgets/CMakeFiles/syncthingwidgets_wizard_tests.dir/tests/wizard.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:2168: syncthingwidgets/CMakeFiles/syncthingwidgets_wizard_tests.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 89%] Linking CXX executable syncthingwidgets_basic_quick_tests
ld: warning: dylib (/nix/store/2hawhgbfv2rv91ivf43whkhqvq21ixmq-qtbase-6.12.1/lib/QtConcurrent.framework/Versions/A/QtConcurrent) was built for newer macOS version (14.4) than being linked (14.0)
ld: warning: dylib (/nix/store/2hawhgbfv2rv91ivf43whkhqvq21ixmq-qtbase-6.12.1/lib/QtNetwork.framework/Versions/A/QtNetwork) was built for newer macOS version (14.4) than being linked (14.0)
ld: warning: dylib (/nix/store/2hawhgbfv2rv91ivf43whkhqvq21ixmq-qtbase-6.12.1/lib/QtWidgets.framework/Versions/A/QtWidgets) was built for newer macOS version (14.4) than being linked (14.0)
ld: warning: dylib (/nix/store/2hawhgbfv2rv91ivf43whkhqvq21ixmq-qtbase-6.12.1/lib/QtCore.framework/Versions/A/QtCore) was built for newer macOS version (14.4) than being linked (14.0)
ld: warning: dylib (/nix/store/2hawhgbfv2rv91ivf43whkhqvq21ixmq-qtbase-6.12.1/lib/QtPrintSupport.framework/Versions/A/QtPrintSupport) was built for newer macOS version (14.4) than being linked (14.0)
ld: warning: dylib (/nix/store/2hawhgbfv2rv91ivf43whkhqvq21ixmq-qtbase-6.12.1/lib/QtCore.framework/Versions/A/QtCore) was built for newer macOS version (14.4) than being linked (14.0)
ld: warning: dylib (/nix/store/2hawhgbfv2rv91ivf43whkhqvq21ixmq-qtbase-6.12.1/lib/QtWidgets.framework/Versions/A/QtWidgets) was built for newer macOS version (14.4) than being linked (14.0)
ld: warning: dylib (/nix/store/2hawhgbfv2rv91ivf43whkhqvq21ixmq-qtbase-6.12.1/lib/QtTest.framework/Versions/A/QtTest) was built for newer macOS version (14.4) than being linked (14.0)
ld: warning: dylib (/nix/store/2hawhgbfv2rv91ivf43whkhqvq21ixmq-qtbase-6.12.1/lib/QtOpenGL.framework/Versions/A/QtOpenGL) was built for newer macOS version (14.4) than being linked (14.0)
ld: warning: dylib (/nix/store/2hawhgbfv2rv91ivf43whkhqvq21ixmq-qtbase-6.12.1/lib/QtGui.framework/Versions/A/QtGui) was built for newer macOS version (14.4) than being linked (14.0)
ld: warning: dylib (/nix/store/2hawhgbfv2rv91ivf43whkhqvq21ixmq-qtbase-6.12.1/lib/QtNetwork.framework/Versions/A/QtNetwork) was built for newer macOS version (14.4) than being linked (14.0)
ld: warning: dylib (/nix/store/2hawhgbfv2rv91ivf43whkhqvq21ixmq-qtbase-6.12.1/lib/QtGui.framework/Versions/A/QtGui) was built for newer macOS version (14.4) than being linked (14.0)
ld: warning: dylib (/nix/store/2hawhgbfv2rv91ivf43whkhqvq21ixmq-qtbase-6.12.1/lib/QtCore.framework/Versions/A/QtCore) was built for newer macOS version (14.4) than being linked (14.0)
[ 89%] Built target syncthingwidgets_basic_quick_tests
make: *** [Makefile:149: all] Error 2</pre>
