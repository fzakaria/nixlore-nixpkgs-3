From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] particl-qt: init at 0.18.1.4
Date: Thu, 01 Nov 2018 19:22:57 +0000
Message-ID: <46760.c435156050@nixpkgs.nixlore.dev>
In-Reply-To: <46760@nixpkgs.nixlore.dev>
References: <46760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46760#issuecomment-435156050
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46760&attempt_id=1f23c9db-7b65-480b-99b8-9d7e705c7a15)

Attempted: particl-qt

Partial log (click to expand)
```
libtool: warning: library '/nix/store/1qabyk51hlaax67hmldyw78q8hrk8ma2-qtbase-5.11.1/lib/libQt5Core.la' was moved.
g++: error: libparticl_wallet.a: No such file or directory
make[2]: *** [Makefile:4840: qt/test/test_particl-qt] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: Leaving directory '/build/particl-core-0.17.0.2/src'
make[1]: *** [Makefile:11905: all-recursive] Error 1
make[1]: Leaving directory '/build/particl-core-0.17.0.2/src'
make: *** [Makefile:796: all-recursive] Error 1
builder for '/nix/store/xgx0rh8ldlckf180pmnq0f5fa7p6cxpb-particl-qt-0.17.0.2.drv' failed with exit code 2
error: build of '/nix/store/xgx0rh8ldlckf180pmnq0f5fa7p6cxpb-particl-qt-0.17.0.2.drv' failed
```
