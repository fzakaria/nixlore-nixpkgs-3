From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.qtkeychain: 0.8.0 -> 0.9.0
Date: Wed, 08 Aug 2018 22:31:46 +0000
Message-ID: <44703.c411574486@nixpkgs.nixlore.dev>
In-Reply-To: <44703@nixpkgs.nixlore.dev>
References: <44703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44703#issuecomment-411574486
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44703&attempt_id=4892a578-b281-47cb-9fab-b62799bac7ff)

Attempted: libsForQt5.qtkeychain

Partial log (click to expand)
```
g++ -c -pipe -ffunction-sections -O2 -fPIC -std=c++1z -fvisibility=hidden -fvisibility-inlines-hidden -fno-exceptions -Wall -W -Wvla -Wdate-time -Wshift-overflow=2 -Wduplicated-cond -Wno-stringop-overflow -D_REENTRANT -DQT_VERSION_STR='"5.11.1"' -DQT_VERSION_MAJOR=5 -DQT_VERSION_MINOR=11 -DQT_VERSION_PATCH=1 -DQT_BOOTSTRAPPED -DQT_NO_CAST_TO_ASCII -DQT_NO_FOREACH -DQT_NO_CAST_FROM_ASCII -DQT_NO_NARROWING_CONVERSIONS_IN_CONNECT -DQT_BUILD_BOOTSTRAP_LIB -DQT_BUILDING_QT -DQT_ASCII_CAST_WARNINGS -DQT_MOC_COMPAT -DQT_USE_QSTRINGBUILDER -DQT_DEPRECATED_WARNINGS -DQT_DISABLE_DEPRECATED_BEFORE=0x050000 -DQT_NO_EXCEPTIONS -D_LARGEFILE64_SOURCE -D_LARGEFILE_SOURCE -DQT_NO_DEBUG -I. -I../../../include -I../../../include/QtCore -I../../../include/QtCore/5.11.1 -I../../../include/QtCore/5.11.1/QtCore -I../../../include/QtXml -I../../../include/QtXml/5.11.1 -I../../../include/QtXml/5.11.1/QtXml -I../../../mkspecs/linux-g++ -o .obj/qsize.o ../../corelib/tools/qsize.cpp
g++ -c -pipe -ffunction-sections -O2 -fPIC -std=c++1z -fvisibility=hidden -fvisibility-inlines-hidden -fno-exceptions -Wall -W -Wvla -Wdate-time -Wshift-overflow=2 -Wduplicated-cond -Wno-stringop-overflow -D_REENTRANT -DQT_VERSION_STR='"5.11.1"' -DQT_VERSION_MAJOR=5 -DQT_VERSION_MINOR=11 -DQT_VERSION_PATCH=1 -DQT_BOOTSTRAPPED -DQT_NO_CAST_TO_ASCII -DQT_NO_FOREACH -DQT_NO_CAST_FROM_ASCII -DQT_NO_NARROWING_CONVERSIONS_IN_CONNECT -DQT_BUILD_BOOTSTRAP_LIB -DQT_BUILDING_QT -DQT_ASCII_CAST_WARNINGS -DQT_MOC_COMPAT -DQT_USE_QSTRINGBUILDER -DQT_DEPRECATED_WARNINGS -DQT_DISABLE_DEPRECATED_BEFORE=0x050000 -DQT_NO_EXCEPTIONS -D_LARGEFILE64_SOURCE -D_LARGEFILE_SOURCE -DQT_NO_DEBUG -I. -I../../../include -I../../../include/QtCore -I../../../include/QtCore/5.11.1 -I../../../include/QtCore/5.11.1/QtCore -I../../../include/QtXml -I../../../include/QtXml/5.11.1 -I../../../include/QtXml/5.11.1/QtXml -I../../../mkspecs/linux-g++ -o .obj/qrect.o ../../corelib/tools/qrect.cpp
g++ -c -pipe -ffunction-sections -O2 -fPIC -std=c++1z -fvisibility=hidden -fvisibility-inlines-hidden -fno-exceptions -Wall -W -Wvla -Wdate-time -Wshift-overflow=2 -Wduplicated-cond -Wno-stringop-overflow -D_REENTRANT -DQT_VERSION_STR='"5.11.1"' -DQT_VERSION_MAJOR=5 -DQT_VERSION_MINOR=11 -DQT_VERSION_PATCH=1 -DQT_BOOTSTRAPPED -DQT_NO_CAST_TO_ASCII -DQT_NO_FOREACH -DQT_NO_CAST_FROM_ASCII -DQT_NO_NARROWING_CONVERSIONS_IN_CONNECT -DQT_BUILD_BOOTSTRAP_LIB -DQT_BUILDING_QT -DQT_ASCII_CAST_WARNINGS -DQT_MOC_COMPAT -DQT_USE_QSTRINGBUILDER -DQT_DEPRECATED_WARNINGS -DQT_DISABLE_DEPRECATED_BEFORE=0x050000 -DQT_NO_EXCEPTIONS -D_LARGEFILE64_SOURCE -D_LARGEFILE_SOURCE -DQT_NO_DEBUG -I. -I../../../include -I../../../include/QtCore -I../../../include/QtCore/5.11.1 -I../../../include/QtCore/5.11.1/QtCore -I../../../include/QtXml -I../../../include/QtXml/5.11.1 -I../../../include/QtXml/5.11.1/QtXml -I../../../mkspecs/linux-g++ -o .obj/qpoint.o ../../corelib/tools/qpoint.cpp
g++ -c -pipe -ffunction-sections -O2 -fPIC -std=c++1z -fvisibility=hidden -fvisibility-inlines-hidden -fno-exceptions -Wall -W -Wvla -Wdate-time -Wshift-overflow=2 -Wduplicated-cond -Wno-stringop-overflow -D_REENTRANT -DQT_VERSION_STR='"5.11.1"' -DQT_VERSION_MAJOR=5 -DQT_VERSION_MINOR=11 -DQT_VERSION_PATCH=1 -DQT_BOOTSTRAPPED -DQT_NO_CAST_TO_ASCII -DQT_NO_FOREACH -DQT_NO_CAST_FROM_ASCII -DQT_NO_NARROWING_CONVERSIONS_IN_CONNECT -DQT_BUILD_BOOTSTRAP_LIB -DQT_BUILDING_QT -DQT_ASCII_CAST_WARNINGS -DQT_MOC_COMPAT -DQT_USE_QSTRINGBUILDER -DQT_DEPRECATED_WARNINGS -DQT_DISABLE_DEPRECATED_BEFORE=0x050000 -DQT_NO_EXCEPTIONS -D_LARGEFILE64_SOURCE -D_LARGEFILE_SOURCE -DQT_NO_DEBUG -I. -I../../../include -I../../../include/QtCore -I../../../include/QtCore/5.11.1 -I../../../include/QtCore/5.11.1/QtCore -I../../../include/QtXml -I../../../include/QtXml/5.11.1 -I../../../include/QtXml/5.11.1/QtXml -I../../../mkspecs/linux-g++ -o .obj/qringbuffer.o ../../corelib/tools/qringbuffer.cpp
g++ -c -pipe -ffunction-sections -O2 -fPIC -std=c++1z -fvisibility=hidden -fvisibility-inlines-hidden -fno-exceptions -Wall -W -Wvla -Wdate-time -Wshift-overflow=2 -Wduplicated-cond -Wno-stringop-overflow -D_REENTRANT -DQT_VERSION_STR='"5.11.1"' -DQT_VERSION_MAJOR=5 -DQT_VERSION_MINOR=11 -DQT_VERSION_PATCH=1 -DQT_BOOTSTRAPPED -DQT_NO_CAST_TO_ASCII -DQT_NO_FOREACH -DQT_NO_CAST_FROM_ASCII -DQT_NO_NARROWING_CONVERSIONS_IN_CONNECT -DQT_BUILD_BOOTSTRAP_LIB -DQT_BUILDING_QT -DQT_ASCII_CAST_WARNINGS -DQT_MOC_COMPAT -DQT_USE_QSTRINGBUILDER -DQT_DEPRECATED_WARNINGS -DQT_DISABLE_DEPRECATED_BEFORE=0x050000 -DQT_NO_EXCEPTIONS -D_LARGEFILE64_SOURCE -D_LARGEFILE_SOURCE -DQT_NO_DEBUG -I. -I../../../include -I../../../include/QtCore -I../../../include/QtCore/5.11.1 -I../../../include/QtCore/5.11.1/QtCore -I../../../include/QtXml -I../../../include/QtXml/5.11.1 -I../../../include/QtXml/5.11.1/QtXml -I../../../mkspecs/linux-g++ -o .obj/qregexp.o ../../corelib/tools/qregexp.cpp
building of '/nix/store/qwrv9gdzbs2mmi3rzzyh02wpsxlsdl3j-qtbase-5.11.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/pyk687ndfz5m7483n58wz1k1lsih0r21-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/1fdhzvm1188f2sckjhwwiw6kiwm3ppi7-qttools-5.11.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/m5pnrczh494rkcfzvcs20kwzvszjwdl4-qtkeychain-qt5-0.9.0.drv': 2 dependencies couldn't be built
error: build of '/nix/store/m5pnrczh494rkcfzvcs20kwzvszjwdl4-qtkeychain-qt5-0.9.0.drv' failed
```
