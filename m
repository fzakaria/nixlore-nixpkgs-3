From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitcoin: 0.15.1 -> 0.16.0
Date: Wed, 28 Feb 2018 14:59:23 +0000
Message-ID: <36121.c369265831@nixpkgs.nixlore.dev>
In-Reply-To: <36121@nixpkgs.nixlore.dev>
References: <36121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36121#issuecomment-369265831
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36121&attempt_id=331341dc-cf6b-4be7-b127-01001f816ab1)

Partial log (click to expand)
```
libtool: warning: library '/nix/store/qbbvdpg81bp9lrmr35kl40vgb98iwahk-qtbase-5.10.1/lib/libQt5DBus.la' was moved.
libtool: warning: library '/nix/store/qbbvdpg81bp9lrmr35kl40vgb98iwahk-qtbase-5.10.1/lib/libQt5Core.la' was moved.
libtool: warning: library '/nix/store/qbbvdpg81bp9lrmr35kl40vgb98iwahk-qtbase-5.10.1/lib/libQt5Core.la' was moved.
  CXX      qt/test/qt_test_test_bitcoin_qt-compattests.o
  CXX      qt/test/qt_test_test_bitcoin_qt-rpcnestedtests.o
  CXX      qt/test/qt_test_test_bitcoin_qt-test_main.o
  CXX      qt/test/qt_test_test_bitcoin_qt-uritests.o
  CXX      test/qt_test_test_bitcoin_qt-test_bitcoin.o
building of ‘/nix/store/z9k7ch7wljp98ijv91xphps43aiha9br-bitcoin-0.16.0.drv’ timed out after 1800 seconds
error: build of ‘/nix/store/z9k7ch7wljp98ijv91xphps43aiha9br-bitcoin-0.16.0.drv’ failed
```
