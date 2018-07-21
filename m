From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: get rid of composableDerivation
Date: Sat, 21 Jul 2018 20:21:40 +0000
Message-ID: <43900.c406821310@nixpkgs.nixlore.dev>
In-Reply-To: <43900@nixpkgs.nixlore.dev>
References: <43900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43900#issuecomment-406821310
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43900&attempt_id=66e2ef10-283f-421b-9f4b-8a2a4355e9aa)

Attempted: php56, php70, php71, php72

Partial log (click to expand)
```
/nix/store/567xp46lrpff076nkbganjdsm76qfyd4-php-7.2.7/lib/build/config.guess: interpreter directive changed from " /bin/sh" to "/nix/store/mdzgfbangzw62b6cb48dg0q83sxdy12y-bash-4.4-p23/bin/sh"
/nix/store/567xp46lrpff076nkbganjdsm76qfyd4-php-7.2.7/lib/build/config.sub: interpreter directive changed from " /bin/sh" to "/nix/store/mdzgfbangzw62b6cb48dg0q83sxdy12y-bash-4.4-p23/bin/sh"
/nix/store/567xp46lrpff076nkbganjdsm76qfyd4-php-7.2.7/lib/build/shtool: interpreter directive changed from "/bin/sh" to "/nix/store/mdzgfbangzw62b6cb48dg0q83sxdy12y-bash-4.4-p23/bin/sh"
moving /nix/store/567xp46lrpff076nkbganjdsm76qfyd4-php-7.2.7/sbin/* to /nix/store/567xp46lrpff076nkbganjdsm76qfyd4-php-7.2.7/bin
strip is /nix/store/8axizw5mf6dx7wip65nbkyrmlkhmjhc5-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/7shfyr3z7x7r0ngigvs77q9p97z3i9k1-php-7.2.7-dev
/nix/store/72gykgbwpkb4kgnk1x6yh5xj3hdr2zhi-php-5.6.36
/nix/store/hmag757qsyasqa0pljb2s7rlhidab6sh-php-7.0.30
/nix/store/884vlf4lyssjgdbw4p9wy96zbdwd5hap-php-7.1.19
/nix/store/567xp46lrpff076nkbganjdsm76qfyd4-php-7.2.7
```
