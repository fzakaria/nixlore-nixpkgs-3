From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clementine: each output should hav a wrapped `GST_PLUGIN_SYSTEM_PATH_1_0`
Date: Tue, 24 Apr 2018 23:02:09 +0000
Message-ID: <39439.c384106622@nixpkgs.nixlore.dev>
In-Reply-To: <39439@nixpkgs.nixlore.dev>
References: <39439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39439#issuecomment-384106622
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39439&attempt_id=acc96e1c-40a4-40a4-a7e7-b7ef89ad5d4c)

Attempted: clementine

Partial log (click to expand)
```
make[2]: Leaving directory '/build/qt-everywhere-opensource-src-4.8.7/src/plugins/accessible'
g++ -c -pipe -O2 -fvisibility=hidden -fvisibility-inlines-hidden -D_REENTRANT -Wall -W -fPIC -DQT_NO_DEBUG -DQT_PLUGIN -DQT_DBUS_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -D_LARGEFILE64_SOURCE -D_LARGEFILE_SOURCE -DQT_SHARED -I../../../../mkspecs/linux-g++ -I. -I../../../../include/QtCore -I../../../../include/QtNetwork -I../../../../include/QtDBus -I../../../../include -I.moc/release-shared -o .obj/release-shared/moc_qnetworkmanagerengine.o .moc/release-shared/moc_qnetworkmanagerengine.cpp
building of '/nix/store/zhsf00dbj1qmq7c222ag4jh0256ppcrr-qt-4.8.7.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/s95i32rjvrb51mwj146fbyjmcykbsp0d-liblastfm-1.0.9.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/647vir78kwdlpfqllwsn7lrv8kpr1cdr-projectm-2.1.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/293m884v3y9k3b85grgv10mfpyh7yjv5-qca-2.1.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/sxwjg47144p2f5ybjxhpw1ykrr6bb3sz-qjson-0.9.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/l6nfg6q46ndrbnbyp7937k7h0bjg251b-libechonest-2.3.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/x6xw3an0r73qllfcj6b9bmrv6rrarfzl-clementine-free-1.3.1.drv': 7 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/x6xw3an0r73qllfcj6b9bmrv6rrarfzl-clementine-free-1.3.1.drv' failed
```
