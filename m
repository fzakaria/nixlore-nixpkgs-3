From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: tidySupport option
Date: Mon, 23 Jul 2018 16:02:30 +0000
Message-ID: <31849.c407110428@nixpkgs.nixlore.dev>
In-Reply-To: <31849@nixpkgs.nixlore.dev>
References: <31849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31849#issuecomment-407110428
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.31849&attempt_id=68849f99-6baa-46ec-ae48-fa161a28a2ec)

Attempted: php

Partial log (click to expand)
```
/nix/store/lw6jm5gg1rqpw70fwfkhcqxm3gncx3lv-php-7.2.7/bin/pecl: interpreter directive changed from "/bin/sh" to "/nix/store/6mhkwk1yvbrncacxk2zasvn4jzivpf3c-bash-4.4-p23/bin/sh"
/nix/store/lw6jm5gg1rqpw70fwfkhcqxm3gncx3lv-php-7.2.7/bin/php-config: interpreter directive changed from " /bin/sh" to "/nix/store/6mhkwk1yvbrncacxk2zasvn4jzivpf3c-bash-4.4-p23/bin/sh"
/nix/store/lw6jm5gg1rqpw70fwfkhcqxm3gncx3lv-php-7.2.7/bin/phpize: interpreter directive changed from "/bin/sh" to "/nix/store/6mhkwk1yvbrncacxk2zasvn4jzivpf3c-bash-4.4-p23/bin/sh"
/nix/store/lw6jm5gg1rqpw70fwfkhcqxm3gncx3lv-php-7.2.7/lib/build/config.guess: interpreter directive changed from " /bin/sh" to "/nix/store/6mhkwk1yvbrncacxk2zasvn4jzivpf3c-bash-4.4-p23/bin/sh"
/nix/store/lw6jm5gg1rqpw70fwfkhcqxm3gncx3lv-php-7.2.7/lib/build/config.sub: interpreter directive changed from " /bin/sh" to "/nix/store/6mhkwk1yvbrncacxk2zasvn4jzivpf3c-bash-4.4-p23/bin/sh"
/nix/store/lw6jm5gg1rqpw70fwfkhcqxm3gncx3lv-php-7.2.7/lib/build/shtool: interpreter directive changed from "/bin/sh" to "/nix/store/6mhkwk1yvbrncacxk2zasvn4jzivpf3c-bash-4.4-p23/bin/sh"
moving /nix/store/lw6jm5gg1rqpw70fwfkhcqxm3gncx3lv-php-7.2.7/sbin/* to /nix/store/lw6jm5gg1rqpw70fwfkhcqxm3gncx3lv-php-7.2.7/bin
strip is /nix/store/qvj6bdvy7vdaxi3my0nq8ghf14njh8wk-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/wgys792d3ha1njw4vkfysrwrbyn2l3d1-php-7.2.7-dev
/nix/store/lw6jm5gg1rqpw70fwfkhcqxm3gncx3lv-php-7.2.7
```
