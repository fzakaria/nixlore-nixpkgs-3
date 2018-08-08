From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v8_6_x: 6.2.414.27 -> 6.6.335
Date: Wed, 08 Aug 2018 02:43:57 +0000
Message-ID: <37344.c411265797@nixpkgs.nixlore.dev>
In-Reply-To: <37344@nixpkgs.nixlore.dev>
References: <37344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37344#issuecomment-411265797
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg build eventstore

Using `nox-review pr` I [got an error](https://gist.github.com/458b08a62675e8d73b1f9889cd6826e5).

```
builder for '/nix/store/n4fagc0hd97scgd2gk926biha7x4vbrm-plv8-2.1.0.drv' failed with exit code 2
error: build of '/nix/store/8ipzpjzq5bcq1nqfbmjb877qx0w6wn5r-EventStore-4.1.1.drv', '/nix/store/9k0qdjmahixa96cqg2fbc9kidb3m8big-php-v8js-1.4.1.drv', '/nix/store/c218vaq6xid711a04d71b5aq50gfaa2d-php-v8-0.1.9.drv', '/nix/store/dg9fwsvlmmac90ycxy45hhglb18jwhrq-php-v8js-1.4.1.drv', '/nix/store/n4fagc0hd97scgd2gk926biha7x4vbrm-plv8-2.1.0.drv', '/nix/store/q96k6qc89p2301nsqvv8y6w85cpsb5wc-php-v8-0.1.9.drv' failed
The invocation of "nix-build -A php72Packages.v8 -A php72Packages.v8js -A php71Packages.v8 -A plv8 -A php71Packages.v8js -A eventstore -A v8_6_x /Users/samuel/.nox/nixpkgs" failed
```

Let's get the output from the bot, it'll be easier to digest.
