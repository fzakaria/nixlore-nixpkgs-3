From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis: 2.18.17 -> 2.18.20
Date: Tue, 29 May 2018 08:41:10 +0000
Message-ID: <41195.c392699163@nixpkgs.nixlore.dev>
In-Reply-To: <41195@nixpkgs.nixlore.dev>
References: <41195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41195#issuecomment-392699163
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41195&attempt_id=4b2cbc2e-a21a-465e-9a54-4dfd965e9cf3)

Attempted: qgis

Partial log (click to expand)
```
building of '/nix/store/f391b1jz9by5q97afnnhmbrkkpw0gq1x-qt-4.8.7.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/dhj5yjc9j99qpl66z9v482ymab7wfkcj-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ma80kvg5p4lhj8p8wfk9vk815rw407n5-python2.7-PyQt-x11-gpl-4.12.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/h4gh44j8jngzwrnjispjhjd3cf15sfys-qca-2.1.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/b9wiywn8ppafp459y5wz6h7zwzmw65k7-qjson-0.9.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/mfcrbhavda67d4kzc9yl8nf3cs80qqf4-qscintilla-qt4-2.9.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/60p6849rcyzk19f254zhaagvypr5nkzx-qwt-5.2.3.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/ls49c6lk7qrqmxaq1clymh6d6s05cjdh-python2.7-qscintilla-2.9.4.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/q6war53hkz1w914jffbmidks3chakck8-qgis-2.18.20.drv': 8 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/q6war53hkz1w914jffbmidks3chakck8-qgis-2.18.20.drv' failed
```
