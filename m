From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: 1.3.0 -> 1.3.1
Date: Thu, 31 May 2018 00:03:03 +0000
Message-ID: <41263.c393357900@nixpkgs.nixlore.dev>
In-Reply-To: <41263@nixpkgs.nixlore.dev>
References: <41263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41263#issuecomment-393357900
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41263&attempt_id=d7fcab80-5a24-4a0c-a878-55eb7abf65e9)

Attempted: qutebrowser

Partial log (click to expand)
```
cannot build derivation '/nix/store/adn6iagz54mq9zvppgnw38w7zm3rbk1x-qtmultimedia-5.10.1.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/d1xx3x0734bd4dx018pmchs0905b66y5-qtquickcontrols-5.10.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/0x2sx48rmdyan115k4crzawzbh2whl05-qtsensors-5.10.1.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/npjsk3zbn6xb22vgrn0xzf2y6sx9q98v-qtwebchannel-5.10.1.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/cbzqii6sh12yr3ad9xlj1lkn6ssdzhr1-qtlocation-5.10.1.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/k5zbxbdr734y3s5rivbw09hb0aqywsfn-qtwebengine-5.10.1.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/vrqzsml748lzswbcsp0i1cpbbdwfninl-qtwebkit-5.9.1.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/bj0k0i2vd7axd271dmhrl9ylga4d0vmd-python3.6-PyQt-5.10.1.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/zjg652dl41dbryfwnwfhvngjm5d3dini-qutebrowser-1.3.1.drv': 3 dependencies couldn't be built
error: build of '/nix/store/zjg652dl41dbryfwnwfhvngjm5d3dini-qutebrowser-1.3.1.drv' failed
```
