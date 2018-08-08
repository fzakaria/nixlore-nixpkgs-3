From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] radare2: 2.7.0 -> 2.8.0, radare2-cutter: 1.6 -> 1.7, refactor
Date: Wed, 08 Aug 2018 12:02:12 +0000
Message-ID: <44650.c411381479@nixpkgs.nixlore.dev>
In-Reply-To: <44650@nixpkgs.nixlore.dev>
References: <44650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44650#issuecomment-411381479
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44650&attempt_id=093c3edc-c921-433e-aeba-955afb21ef65)

Attempted: radare2, radare2-cutter

Partial log (click to expand)
```
cannot build derivation '/nix/store/p7xi7nmizxak273gc03qlc7822f957aa-qtsvg-5.11.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/hyw3awsisl0v50pr84f5hpy2f5dldzk9-qtxmlpatterns-5.11.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/kvk249wsmallnsxxxmc4id9z47lrjmi1-qtdeclarative-5.11.1.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/crgiwiaka5gslhdvjjc3f0ix1h4ngr9a-qtmultimedia-5.11.1.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/p7dx0sjdwf7fzvf63kbv72djzgw6fkha-qtquickcontrols-5.11.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/81l0xn5xj7cln2sbqalx5a9711449la9-qtwebchannel-5.11.1.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/c7fqkdw7lykxvshzm8871hjv9kbiw0qj-qtlocation-5.11.1.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/cwmkbvbagd1dy9v4bfsiv7lg851qpg1q-qtwebengine-5.11.1.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/rgjv46vgwk8hj7fcawhlrmzqybbnki0v-radare2-cutter-1.6.drv': 4 dependencies couldn't be built
error: build of '/nix/store/rgjv46vgwk8hj7fcawhlrmzqybbnki0v-radare2-cutter-1.6.drv' failed
```
