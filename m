From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5: 5.11.0 -> 5.11.1
Date: Mon, 25 Jun 2018 17:35:57 +0000
Message-ID: <42351.c400033827@nixpkgs.nixlore.dev>
In-Reply-To: <42351@nixpkgs.nixlore.dev>
References: <42351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42351#issuecomment-400033827
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42351&attempt_id=c4acfb96-1275-4af6-8a19-30cb8bf342fe)

Attempted: qt511.qmake, qt511.qttools

Partial log (click to expand)
```
cannot build derivation '/nix/store/slbmq08jxwwjc3qbf05z4mrwjfbm5wsq-cairo-1.15.12.drv': 20 dependencies couldn't be built
cannot build derivation '/nix/store/gq5kyjyf6xq0vwwdljdqpg32mxbxv0n1-apple-framework-AudioToolbox.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/hsrgp18lcfnqyrnrpn91gcqrk2k0syyf-harfbuzz-1.8.0.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/fs5g4xzxfhhjz99mp6bnsj7grpz3zlgi-apple-framework-AppKit.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/5805vzc584677b8sfi412rvsp6sp3ap9-harfbuzz-icu-1.8.0.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/rxfbs80qc7riqhaw6xzyabr50wgkkdqv-apple-framework-Cocoa.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/9y94xbpcar30awrbr28h7mvcyf766qpw-qtbase-5.11.1.drv': 43 dependencies couldn't be built
cannot build derivation '/nix/store/pmksnpjc7j7s2267mj8bi3h2z7vsp29r-hook.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/xwxg3mw05qv0gqgf8hz2s4qvdjs0z2ml-qttools-5.11.1.drv': 6 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/pmksnpjc7j7s2267mj8bi3h2z7vsp29r-hook.drv', '/nix/store/xwxg3mw05qv0gqgf8hz2s4qvdjs0z2ml-qttools-5.11.1.drv' failed
```
