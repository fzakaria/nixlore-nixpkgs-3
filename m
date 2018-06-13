From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlint: init at 0.1.7
Date: Wed, 13 Jun 2018 07:45:41 +0000
Message-ID: <41901.c396846057@nixpkgs.nixlore.dev>
In-Reply-To: <41901@nixpkgs.nixlore.dev>
References: <41901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41901#issuecomment-396846057
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41901&attempt_id=2e456747-fc7b-4b0e-beed-8646a475caf4)

Attempted: sqlint

Partial log (click to expand)
```

extconf failed, exit code 1

Gem files will remain installed in /nix/store/xnz9iic8v6mdbk8qp2rzy7scr11p1yxs-ruby2.4.4-pg_query-0.13.5/lib/ruby/gems/2.4.0/gems/pg_query-0.13.5 for inspection.
Results logged to /nix/store/xnz9iic8v6mdbk8qp2rzy7scr11p1yxs-ruby2.4.4-pg_query-0.13.5/lib/ruby/gems/2.4.0/extensions/x86_64-linux/2.4.0/pg_query-0.13.5/gem_make.out
builder for '/nix/store/pzxk5p2977yzkqa50cf6dkhkcvj9frfw-ruby2.4.4-pg_query-0.13.5.drv' failed with exit code 1
cannot build derivation '/nix/store/7wvvifm9747l600v4vqdkd3hn1pp4y18-ruby2.4.4-sqlint-0.1.7.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/pcxjpnqn58rxwhz6dz5gqf7lk9alb2g1-sqlint-0.1.7.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/j5l18sc0wnw643d2b3y8aja9xnfcb3xw-sqlint-0.1.7.drv': 1 dependencies couldn't be built
error: build of '/nix/store/j5l18sc0wnw643d2b3y8aja9xnfcb3xw-sqlint-0.1.7.drv' failed
```
