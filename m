From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: 7.2.3 -> 7.2.4
Date: Wed, 28 Mar 2018 08:12:28 +0000
Message-ID: <37972.c376800189@nixpkgs.nixlore.dev>
In-Reply-To: <37972@nixpkgs.nixlore.dev>
References: <37972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37972#issuecomment-376800189
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37972&attempt_id=128acb39-b20c-494b-824f-253c05b8bf13)

Attempted: php

Partial log (click to expand)
```
/nix/store/qbkmdmw730b831v705gh6rka6qyc9xw8-php-7.2.4/bin/pear: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/qbkmdmw730b831v705gh6rka6qyc9xw8-php-7.2.4/bin/php-config: interpreter directive changed from " /bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/qbkmdmw730b831v705gh6rka6qyc9xw8-php-7.2.4/bin/phpize: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/qbkmdmw730b831v705gh6rka6qyc9xw8-php-7.2.4...
moving /nix/store/qbkmdmw730b831v705gh6rka6qyc9xw8-php-7.2.4/sbin/* to /nix/store/qbkmdmw730b831v705gh6rka6qyc9xw8-php-7.2.4/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/f03da4vikbhih7gry4n2nncnvhqzwggi-php-7.2.4-dev
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/f03da4vikbhih7gry4n2nncnvhqzwggi-php-7.2.4-dev
checking for references to /build in /nix/store/f03da4vikbhih7gry4n2nncnvhqzwggi-php-7.2.4-dev...
/nix/store/qbkmdmw730b831v705gh6rka6qyc9xw8-php-7.2.4
```
