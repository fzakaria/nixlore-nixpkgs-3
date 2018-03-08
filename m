From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin-abc: 0.16.0 -> 0.16.2
Date: Thu, 08 Mar 2018 23:24:51 +0000
Message-ID: <36557.c371659926@nixpkgs.nixlore.dev>
In-Reply-To: <36557@nixpkgs.nixlore.dev>
References: <36557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36557#issuecomment-371659926
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36557&attempt_id=107dcdb1-c594-42e3-9f1b-d468cfc25c60)

Partial log (click to expand)
```
  CXX      qt/qt_libbitcoinqt_a-guiutil.o
  CXX      qt/qt_libbitcoinqt_a-intro.o
  CXX      qt/qt_libbitcoinqt_a-modaloverlay.o
  CXX      qt/qt_libbitcoinqt_a-networkstyle.o
  CXX      qt/qt_libbitcoinqt_a-notificator.o
  CXX      qt/qt_libbitcoinqt_a-optionsdialog.o
  CXX      qt/qt_libbitcoinqt_a-optionsmodel.o
  CXX      qt/qt_libbitcoinqt_a-peertablemodel.o
building of ‘/nix/store/5xv3hgz46iw3jclhjb243cmvcc3xcc0p-bitcoin-abc-0.16.2.drv’ timed out after 3600 seconds
error: build of ‘/nix/store/5xv3hgz46iw3jclhjb243cmvcc3xcc0p-bitcoin-abc-0.16.2.drv’ failed
```
