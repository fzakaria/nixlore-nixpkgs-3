From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: 7.2.4 -> 7.2.5
Date: Thu, 26 Apr 2018 07:22:20 +0000
Message-ID: <39528.c384540022@nixpkgs.nixlore.dev>
In-Reply-To: <39528@nixpkgs.nixlore.dev>
References: <39528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39528#issuecomment-384540022
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39528&attempt_id=e7582a2f-3473-4dea-a50a-986d36e35fde)

Attempted: php

Partial log (click to expand)
```
/nix/store/ibgxb16jzbhj64ma1kwdy1kcfps1wzs8-php-7.2.5/bin/pecl: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/ibgxb16jzbhj64ma1kwdy1kcfps1wzs8-php-7.2.5/bin/php-config: interpreter directive changed from " /bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/ibgxb16jzbhj64ma1kwdy1kcfps1wzs8-php-7.2.5/bin/phpize: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/ibgxb16jzbhj64ma1kwdy1kcfps1wzs8-php-7.2.5/lib/build/config.guess: interpreter directive changed from " /bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/ibgxb16jzbhj64ma1kwdy1kcfps1wzs8-php-7.2.5/lib/build/config.sub: interpreter directive changed from " /bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/ibgxb16jzbhj64ma1kwdy1kcfps1wzs8-php-7.2.5/lib/build/shtool: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
moving /nix/store/ibgxb16jzbhj64ma1kwdy1kcfps1wzs8-php-7.2.5/sbin/* to /nix/store/ibgxb16jzbhj64ma1kwdy1kcfps1wzs8-php-7.2.5/bin
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/pwhfa31rkii8nblfr8a1rbi3qpzgxndh-php-7.2.5-dev
/nix/store/ibgxb16jzbhj64ma1kwdy1kcfps1wzs8-php-7.2.5
```
