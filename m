From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis: 2.18.17 -> 2.18.20
Date: Tue, 29 May 2018 23:33:16 +0000
Message-ID: <41195.c392981327@nixpkgs.nixlore.dev>
In-Reply-To: <41195@nixpkgs.nixlore.dev>
References: <41195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41195#issuecomment-392981327
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41195&attempt_id=ea6fe776-1db6-47be-bce9-da32cd030be0)

Attempted: qgis

Partial log (click to expand)
```
building of '/nix/store/1m4j2a58yywvlzq4m9q0cxsn8z3f6q3x-qt-4.8.7.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/6a77bibx5pllxkvgr3lpgkjc3pcka953-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vn8ywa0nvh1cq1yngnwdfrd4lgs0ghxz-python2.7-PyQt-x11-gpl-4.12.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/scpig9y42wslmbbxsdvw837sjfbsqmjm-qca-2.1.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/q1a72mxa3xyw4xvvgkba3ycqln0z1ybp-qjson-0.9.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/rnkrp0ap9zc0dh004zprf9065dj307dh-qscintilla-qt4-2.9.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/qfd3y6l8b70h5fs8xgb6g23ky3gz6xyx-qwt-5.2.3.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/hc6bindingmp5331zknn67c8n15fp5pg-python2.7-qscintilla-2.9.4.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/xl4lwh0v6bzhda245l9vi2ifi05fxpa2-qgis-2.18.20.drv': 8 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/xl4lwh0v6bzhda245l9vi2ifi05fxpa2-qgis-2.18.20.drv' failed
```
