From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sqlite: 3.22.0 -> 3.23.1
Date: Fri, 18 May 2018 19:04:29 +0000
Message-ID: <40626.c390303032@nixpkgs.nixlore.dev>
In-Reply-To: <40626@nixpkgs.nixlore.dev>
References: <40626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40626#issuecomment-390303032
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40626&attempt_id=bfdd0333-559d-4fba-83ed-7a99a03ee398)

Attempted: sqlite, sqlite3_analyzer

Partial log (click to expand)
```
cannot build derivation '/nix/store/fg3w82dqpdyn6ay3izx5az161jyajwcl-openssl-1.0.2o.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/3giwidznplsmh925g36mfd8w4755crh2-pkg-config-0.29.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/pvpzxjmmsxllj6k5bh0q2pcs0166kmnq-libssh2-1.8.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/kscs6vbyxdbr31b8blij17wb4zx9cliy-nghttp2-1.24.0.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/2rfqw4fmgvma034lz54bij78xqgs2pzy-curl-7.60.0.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/0wgm5y5030kdvx5vpkl0addj19b7i219-sqlite-autoconf-3230100.tar.gz.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/91rr7vs3h65yfg1qfkdc2sphq7ljb01c-sqlite-src-3230100.zip.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/rhyf529xxrkzdvlc9dza973lrmvfw6sb-sqlite-3.23.1.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/n0ivwxidyli65pbpvrf95pgap8avlfdp-sqlite3_analyzer-3.23.1.drv': 5 dependencies couldn't be built
error: build of '/nix/store/n0ivwxidyli65pbpvrf95pgap8avlfdp-sqlite3_analyzer-3.23.1.drv', '/nix/store/rhyf529xxrkzdvlc9dza973lrmvfw6sb-sqlite-3.23.1.drv' failed
```
