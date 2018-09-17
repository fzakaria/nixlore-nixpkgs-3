From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] php: added argon2 option for php 7.2+
Date: Mon, 17 Sep 2018 16:03:39 +0000
Message-ID: <46785.c422074315@nixpkgs.nixlore.dev>
In-Reply-To: <46785@nixpkgs.nixlore.dev>
References: <46785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46785#issuecomment-422074315
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46785&attempt_id=1767d4f2-2609-41db-8d8f-263114b51329)

Attempted: php72

Partial log (click to expand)
```
/nix/store/0qj01qzrxx9sfnx3gdyq180bnyc5c955-php-7.2.10/bin/pear: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/0qj01qzrxx9sfnx3gdyq180bnyc5c955-php-7.2.10/bin/php-config: interpreter directive changed from " /bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/0qj01qzrxx9sfnx3gdyq180bnyc5c955-php-7.2.10/bin/phpize: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/0qj01qzrxx9sfnx3gdyq180bnyc5c955-php-7.2.10...
moving /nix/store/0qj01qzrxx9sfnx3gdyq180bnyc5c955-php-7.2.10/sbin/* to /nix/store/0qj01qzrxx9sfnx3gdyq180bnyc5c955-php-7.2.10/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/xc2ba62kp3n4rs68x8v44k6nq77pa08j-php-7.2.10-dev
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/xc2ba62kp3n4rs68x8v44k6nq77pa08j-php-7.2.10-dev
checking for references to /build in /nix/store/xc2ba62kp3n4rs68x8v44k6nq77pa08j-php-7.2.10-dev...
/nix/store/0qj01qzrxx9sfnx3gdyq180bnyc5c955-php-7.2.10
```
