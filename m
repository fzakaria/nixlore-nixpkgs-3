From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: drop 5.6 and 7.0
Date: Sun, 29 Jul 2018 18:43:36 +0000
Message-ID: <44197.c408697187@nixpkgs.nixlore.dev>
In-Reply-To: <44197@nixpkgs.nixlore.dev>
References: <44197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44197#issuecomment-408697187
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44197&attempt_id=6611a4ad-b05e-47cd-a531-859e8b1307c3)

Attempted: php

Partial log (click to expand)
```
/nix/store/jibjzn2kl4vl1sm230rwcb0zsndxmqyc-php-7.2.8/bin/pear: interpreter directive changed from "/bin/sh" to "/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/sh"
/nix/store/jibjzn2kl4vl1sm230rwcb0zsndxmqyc-php-7.2.8/bin/php-config: interpreter directive changed from " /bin/sh" to "/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/sh"
/nix/store/jibjzn2kl4vl1sm230rwcb0zsndxmqyc-php-7.2.8/bin/phpize: interpreter directive changed from "/bin/sh" to "/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/jibjzn2kl4vl1sm230rwcb0zsndxmqyc-php-7.2.8...
moving /nix/store/jibjzn2kl4vl1sm230rwcb0zsndxmqyc-php-7.2.8/sbin/* to /nix/store/jibjzn2kl4vl1sm230rwcb0zsndxmqyc-php-7.2.8/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/gz42m345a55lgwljpanllwdsir1j78km-php-7.2.8-dev
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/gz42m345a55lgwljpanllwdsir1j78km-php-7.2.8-dev
checking for references to /build in /nix/store/gz42m345a55lgwljpanllwdsir1j78km-php-7.2.8-dev...
/nix/store/jibjzn2kl4vl1sm230rwcb0zsndxmqyc-php-7.2.8
```
