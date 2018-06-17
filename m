From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlint: init at 0.1.7
Date: Sun, 17 Jun 2018 01:19:17 +0000
Message-ID: <41901.c397848136@nixpkgs.nixlore.dev>
In-Reply-To: <41901@nixpkgs.nixlore.dev>
References: <41901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41901#issuecomment-397848136
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41901&attempt_id=1fd3304d-cd79-4c79-a043-122f3dcf7a04)

Attempted: sqlint

Partial log (click to expand)
```

make failed, exit code 2

Gem files will remain installed in /nix/store/sv05pi4pnlh3j13x7p1vb91p07fik06d-ruby2.4.4-pg_query-1.0.0/lib/ruby/gems/2.4.0/gems/pg_query-1.0.0 for inspection.
Results logged to /nix/store/sv05pi4pnlh3j13x7p1vb91p07fik06d-ruby2.4.4-pg_query-1.0.0/lib/ruby/gems/2.4.0/extensions/aarch64-linux/2.4.0/pg_query-1.0.0/gem_make.out
builder for '/nix/store/x2frihqqnc3y3xsv3ywixl00qsnq9y9l-ruby2.4.4-pg_query-1.0.0.drv' failed with exit code 1
cannot build derivation '/nix/store/7j9qzk60mmck6dabkhgipnsad552z21m-ruby2.4.4-sqlint-0.1.7.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/xjcjqygr8p5h333vndqv4x469hd6yny3-sqlint-0.1.7.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/grw3rqikl6b49cbyysy611ks14xc2299-sqlint-0.1.7.drv': 1 dependencies couldn't be built
error: build of '/nix/store/grw3rqikl6b49cbyysy611ks14xc2299-sqlint-0.1.7.drv' failed
```
