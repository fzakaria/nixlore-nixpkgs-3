From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlint: init at 0.1.7
Date: Wed, 13 Jun 2018 07:45:36 +0000
Message-ID: <41901.c396846042@nixpkgs.nixlore.dev>
In-Reply-To: <41901@nixpkgs.nixlore.dev>
References: <41901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41901#issuecomment-396846042
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41901&attempt_id=5178e8b2-34e8-42e8-99c2-bc8e1578a38f)

Attempted: sqlint

Partial log (click to expand)
```

extconf failed, exit code 1

Gem files will remain installed in /nix/store/7q37m0kzkp083bn04qcc81rbikchwap8-ruby2.4.4-pg_query-0.13.5/lib/ruby/gems/2.4.0/gems/pg_query-0.13.5 for inspection.
Results logged to /nix/store/7q37m0kzkp083bn04qcc81rbikchwap8-ruby2.4.4-pg_query-0.13.5/lib/ruby/gems/2.4.0/extensions/aarch64-linux/2.4.0/pg_query-0.13.5/gem_make.out
builder for '/nix/store/q8fj6i9nq5crnspsyd1717iw888knzqm-ruby2.4.4-pg_query-0.13.5.drv' failed with exit code 1
cannot build derivation '/nix/store/wi29fbjqc3kgvfxijkm8j2gd3whl5ncn-ruby2.4.4-sqlint-0.1.7.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5cdndbpfsy8avyyixvgd6fra5x4kb4rj-sqlint-0.1.7.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/nwkxxnbmx9yqlidp0rdmif4ys2hr0v9p-sqlint-0.1.7.drv': 1 dependencies couldn't be built
error: build of '/nix/store/nwkxxnbmx9yqlidp0rdmif4ys2hr0v9p-sqlint-0.1.7.drv' failed
```
