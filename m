From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: 7.2.5 -> 7.2.6
Date: Sat, 26 May 2018 18:20:29 +0000
Message-ID: <41105.c392278840@nixpkgs.nixlore.dev>
In-Reply-To: <41105@nixpkgs.nixlore.dev>
References: <41105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41105#issuecomment-392278840
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41105&attempt_id=ee6b55e8-bae4-47e7-99c7-023915d11293)

Attempted: php

Partial log (click to expand)
```
/nix/store/wapxdyw5y1a0bjpkykmh45ijzq65amjq-php-7.2.6/bin/pecl: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/wapxdyw5y1a0bjpkykmh45ijzq65amjq-php-7.2.6/bin/php-config: interpreter directive changed from " /bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/wapxdyw5y1a0bjpkykmh45ijzq65amjq-php-7.2.6/bin/phpize: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/wapxdyw5y1a0bjpkykmh45ijzq65amjq-php-7.2.6/lib/build/config.guess: interpreter directive changed from " /bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/wapxdyw5y1a0bjpkykmh45ijzq65amjq-php-7.2.6/lib/build/config.sub: interpreter directive changed from " /bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/wapxdyw5y1a0bjpkykmh45ijzq65amjq-php-7.2.6/lib/build/shtool: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
moving /nix/store/wapxdyw5y1a0bjpkykmh45ijzq65amjq-php-7.2.6/sbin/* to /nix/store/wapxdyw5y1a0bjpkykmh45ijzq65amjq-php-7.2.6/bin
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/jx078zxanqyyjabqq90aj632ab0i0iwd-php-7.2.6-dev
/nix/store/wapxdyw5y1a0bjpkykmh45ijzq65amjq-php-7.2.6
```
