From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb, mariadb.connector-c: fix source URLs
Date: Sat, 09 Jun 2018 23:41:17 +0000
Message-ID: <41767.c396006586@nixpkgs.nixlore.dev>
In-Reply-To: <41767@nixpkgs.nixlore.dev>
References: <41767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41767#issuecomment-396006586
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41767&attempt_id=bf56dcb4-4498-4979-b186-c125ec769226)

Attempted: gnome3.totem, mariadb, mypy, npth, nzbget

The following builds were skipped because they don't evaluate on x86_64-linux: emacsMacport, hello-unfree

Partial log (click to expand)
```
[1330/2153] Building CXX object Source/WebCore/CMakeFiles/WebCoreTestSupport.dir/__/__/DerivedSources/WebCore/JSInternals.cpp.o
building of '/nix/store/zm4x6ikn75crfp8szn15h507zmqj25nl-webkitgtk-2.20.2.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/x4iw031zfpbrgrij0r3sha7hn9l6njqq-gnome-online-accounts-3.28.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/g03is19pmn41v2axyzl10kgnzahi0mac-libgdata-0.17.9.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/c9bl545vbj8kph02jj1ihc35wlc72rfp-evolution-data-server-3.28.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/wy5wn8xqz84dl67r334mzhhwsw12s5rc-grilo-plugins-0.3.5.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/8bjx1mvnknxr8366wc4mpfj83kmkj7kq-tracker-miners-2.0.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/balilr9npjgs5h86ygc204apk36mvxmx-nautilus-3.28.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/lr7c88i56xpvapfxwdllfh7mrn6a9sk4-totem-3.26.0.drv': 2 dependencies couldn't be built
error: build of '/nix/store/lr7c88i56xpvapfxwdllfh7mrn6a9sk4-totem-3.26.0.drv' failed
```
