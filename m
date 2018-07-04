From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxqt.qterminal: 0.8.0 -> 0.9.0
Date: Wed, 04 Jul 2018 02:04:19 +0000
Message-ID: <42963.c402341442@nixpkgs.nixlore.dev>
In-Reply-To: <42963@nixpkgs.nixlore.dev>
References: <42963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42963#issuecomment-402341442
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42963&attempt_id=b09ca41e-72f8-437d-8b84-4b2c66ee1b91)

Attempted: lxqt.qterminal

Partial log (click to expand)
```
/tmp/nix-build-qtermwidget-0.9.0.drv-0/source/lib/kpty.cpp:87:11: fatal error: 'utmp.h' file not found
# include <utmp.h>
          ^~~~~~~~
1 error generated.
make[2]: *** [CMakeFiles/qtermwidget5.dir/build.make:236: CMakeFiles/qtermwidget5.dir/lib/kpty.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:68: CMakeFiles/qtermwidget5.dir/all] Error 2
make: *** [Makefile:130: all] Error 2
builder for '/nix/store/8xvq810p7lh60g9nadvrmzjpn8nkzyjk-qtermwidget-0.9.0.drv' failed with exit code 2
cannot build derivation '/nix/store/sy6rp2f1kb2nq102zbc7z275klhacmgd-qterminal-0.9.0.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/sy6rp2f1kb2nq102zbc7z275klhacmgd-qterminal-0.9.0.drv' failed
```
