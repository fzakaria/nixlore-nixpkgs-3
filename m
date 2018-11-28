From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: Remove static libs using host platform extension
Date: Wed, 28 Nov 2018 11:09:09 +0000
Message-ID: <51155.c442409489@nixpkgs.nixlore.dev>
In-Reply-To: <51155@nixpkgs.nixlore.dev>
References: <51155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51155#issuecomment-442409489
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51155&attempt_id=f490c215-a879-40a9-a7c9-acabe8421b20)

Attempted: postgresql

Partial log (click to expand)
```
cannot build derivation '/nix/store/5q080wfp1cnrskmysa781z4yg7clq6dn-sqlite-3.25.3.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/47ix7k3df056gy3zkg36gyvhqp04hfhv-tzdata-2018e.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/9i511b2sfk1xzmh7ns9fszp95dq25v8w-hook.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/9s0p7d467n96n3pm821a607glyr7a27m-ncurses-6.1-20181027.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/bhk6vzw9f73ss6q7f8fj87indlqq44p6-openssl-1.0.2q.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/q56cz2vdpk2ixbnsq5a071ccaxgi28js-readline-6.3p08.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/vjzvg856fw71ij0r0g8hqn512za74vag-python-2.7.15.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/d0l2zahr99nczia73bn8kaf934yljvw2-libxml2-2.9.8.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/yzrn7yr8npclh551drpp97lw2ki5rpvz-postgresql-9.6.11.drv': 9 dependencies couldn't be built
error: build of '/nix/store/yzrn7yr8npclh551drpp97lw2ki5rpvz-postgresql-9.6.11.drv' failed
```
