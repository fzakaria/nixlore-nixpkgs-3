From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php: 7.2.8 -> 7.2.10, 7.1.21 -> 7.1.22
Date: Sat, 15 Sep 2018 12:39:15 +0000
Message-ID: <46694.c421563912@nixpkgs.nixlore.dev>
In-Reply-To: <46694@nixpkgs.nixlore.dev>
References: <46694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46694#issuecomment-421563912
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46694&attempt_id=96733fbc-0eff-4269-a142-934c86352152)

Attempted: php

Partial log (click to expand)
```
/nix/store/rn16hz5rzy5rniknwkqnlxykljfmbv18-php-7.2.10/bin/pear: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/rn16hz5rzy5rniknwkqnlxykljfmbv18-php-7.2.10/bin/php-config: interpreter directive changed from " /bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/rn16hz5rzy5rniknwkqnlxykljfmbv18-php-7.2.10/bin/phpize: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/rn16hz5rzy5rniknwkqnlxykljfmbv18-php-7.2.10...
moving /nix/store/rn16hz5rzy5rniknwkqnlxykljfmbv18-php-7.2.10/sbin/* to /nix/store/rn16hz5rzy5rniknwkqnlxykljfmbv18-php-7.2.10/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/r9pcvyfp4w7vlrngx9ws36zcxzvwsmmj-php-7.2.10-dev
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/r9pcvyfp4w7vlrngx9ws36zcxzvwsmmj-php-7.2.10-dev
checking for references to /build in /nix/store/r9pcvyfp4w7vlrngx9ws36zcxzvwsmmj-php-7.2.10-dev...
/nix/store/rn16hz5rzy5rniknwkqnlxykljfmbv18-php-7.2.10
```
