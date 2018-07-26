From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: get rid of composableDerivation
Date: Thu, 26 Jul 2018 10:22:33 +0000
Message-ID: <43900.c408051149@nixpkgs.nixlore.dev>
In-Reply-To: <43900@nixpkgs.nixlore.dev>
References: <43900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43900#issuecomment-408051149
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43900&attempt_id=8ae77629-3401-41d9-8703-e032077e258a)

Attempted: php

Partial log (click to expand)
```
/nix/store/llrvlw0r7nznq8s61ib4pw8rb7jizmn8-php-7.2.7/bin/pecl: interpreter directive changed from "/bin/sh" to "/nix/store/ryb1pmpqm7xiznq5574lifykqrr30hg6-bash-4.4-p23/bin/sh"
/nix/store/llrvlw0r7nznq8s61ib4pw8rb7jizmn8-php-7.2.7/bin/php-config: interpreter directive changed from " /bin/sh" to "/nix/store/ryb1pmpqm7xiznq5574lifykqrr30hg6-bash-4.4-p23/bin/sh"
/nix/store/llrvlw0r7nznq8s61ib4pw8rb7jizmn8-php-7.2.7/bin/phpize: interpreter directive changed from "/bin/sh" to "/nix/store/ryb1pmpqm7xiznq5574lifykqrr30hg6-bash-4.4-p23/bin/sh"
/nix/store/llrvlw0r7nznq8s61ib4pw8rb7jizmn8-php-7.2.7/lib/build/config.guess: interpreter directive changed from " /bin/sh" to "/nix/store/ryb1pmpqm7xiznq5574lifykqrr30hg6-bash-4.4-p23/bin/sh"
/nix/store/llrvlw0r7nznq8s61ib4pw8rb7jizmn8-php-7.2.7/lib/build/config.sub: interpreter directive changed from " /bin/sh" to "/nix/store/ryb1pmpqm7xiznq5574lifykqrr30hg6-bash-4.4-p23/bin/sh"
/nix/store/llrvlw0r7nznq8s61ib4pw8rb7jizmn8-php-7.2.7/lib/build/shtool: interpreter directive changed from "/bin/sh" to "/nix/store/ryb1pmpqm7xiznq5574lifykqrr30hg6-bash-4.4-p23/bin/sh"
moving /nix/store/llrvlw0r7nznq8s61ib4pw8rb7jizmn8-php-7.2.7/sbin/* to /nix/store/llrvlw0r7nznq8s61ib4pw8rb7jizmn8-php-7.2.7/bin
strip is /nix/store/sixx1lfy97125f6hxymbwn64cb8z62p3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/vsgp6rf36yg6wxgiskpcr2b5r03kzhkm-php-7.2.7-dev
/nix/store/llrvlw0r7nznq8s61ib4pw8rb7jizmn8-php-7.2.7
```
