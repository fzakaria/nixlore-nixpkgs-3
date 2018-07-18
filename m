From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: 7.2.7 -> 7.2.8
Date: Wed, 18 Jul 2018 16:08:13 +0000
Message-ID: <43740.c405986599@nixpkgs.nixlore.dev>
In-Reply-To: <43740@nixpkgs.nixlore.dev>
References: <43740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43740#issuecomment-405986599
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43740&attempt_id=a8f4801b-4e34-4673-96c8-114f50452784)

Attempted: php

Partial log (click to expand)
```
/nix/store/gf9mj71l7pqxmf8jwpbbdmy6281jq0ff-php-7.2.8/bin/pecl: interpreter directive changed from "/bin/sh" to "/nix/store/mdzgfbangzw62b6cb48dg0q83sxdy12y-bash-4.4-p23/bin/sh"
/nix/store/gf9mj71l7pqxmf8jwpbbdmy6281jq0ff-php-7.2.8/bin/php-config: interpreter directive changed from " /bin/sh" to "/nix/store/mdzgfbangzw62b6cb48dg0q83sxdy12y-bash-4.4-p23/bin/sh"
/nix/store/gf9mj71l7pqxmf8jwpbbdmy6281jq0ff-php-7.2.8/bin/phpize: interpreter directive changed from "/bin/sh" to "/nix/store/mdzgfbangzw62b6cb48dg0q83sxdy12y-bash-4.4-p23/bin/sh"
/nix/store/gf9mj71l7pqxmf8jwpbbdmy6281jq0ff-php-7.2.8/lib/build/config.guess: interpreter directive changed from " /bin/sh" to "/nix/store/mdzgfbangzw62b6cb48dg0q83sxdy12y-bash-4.4-p23/bin/sh"
/nix/store/gf9mj71l7pqxmf8jwpbbdmy6281jq0ff-php-7.2.8/lib/build/config.sub: interpreter directive changed from " /bin/sh" to "/nix/store/mdzgfbangzw62b6cb48dg0q83sxdy12y-bash-4.4-p23/bin/sh"
/nix/store/gf9mj71l7pqxmf8jwpbbdmy6281jq0ff-php-7.2.8/lib/build/shtool: interpreter directive changed from "/bin/sh" to "/nix/store/mdzgfbangzw62b6cb48dg0q83sxdy12y-bash-4.4-p23/bin/sh"
moving /nix/store/gf9mj71l7pqxmf8jwpbbdmy6281jq0ff-php-7.2.8/sbin/* to /nix/store/gf9mj71l7pqxmf8jwpbbdmy6281jq0ff-php-7.2.8/bin
strip is /nix/store/8axizw5mf6dx7wip65nbkyrmlkhmjhc5-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/f7g842nrr2pbc23v82kjmy87cdmh2mw3-php-7.2.8-dev
/nix/store/gf9mj71l7pqxmf8jwpbbdmy6281jq0ff-php-7.2.8
```
