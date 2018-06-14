From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libidn: 1.34 -> 1.35
Date: Thu, 14 Jun 2018 14:25:15 +0000
Message-ID: <41998.c397314912@nixpkgs.nixlore.dev>
In-Reply-To: <41998@nixpkgs.nixlore.dev>
References: <41998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41998#issuecomment-397314912
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41998&attempt_id=77ec985e-e1a7-4902-90e6-d54646f7cb72)

Attempted: libidn

Partial log (click to expand)
```
cannot build derivation '/nix/store/vz7y76inyjvk2ms42j880dagsddj305f-libev-4.24.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/0nn6cwflphypgp7ihp2gab341inn0g2c-perl-5.24.3.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/rw8zqzkjp5wj3x3sxcrd2knp2mg8hpq1-pkg-config-0.29.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ginc24zrmr7i42pym7qspfqfihzdzrrs-openssl-1.0.2o.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/mkgl6r0vccib3x9201bjzha9nblc2v3i-libssh2-1.8.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/ss9wbr473j4rlqndgjghzq41f87zwg0y-nghttp2-1.32.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/7167q8drrff4br1x1hp28vlbxniwvkfl-curl-7.60.0.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/byraa8abxls4rh3hdym7l0vsyq4d4p1a-libidn-1.35.tar.gz.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/bmxbk3gzllic9wssfqxax1q1flyf8bks-libidn-1.35.drv': 2 dependencies couldn't be built
error: build of '/nix/store/bmxbk3gzllic9wssfqxax1q1flyf8bks-libidn-1.35.drv' failed
```
