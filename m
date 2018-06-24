From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.imagick: 3.4.3RC1 -> 3.4.3
Date: Sun, 24 Jun 2018 20:32:16 +0000
Message-ID: <42384.c399785471@nixpkgs.nixlore.dev>
In-Reply-To: <42384@nixpkgs.nixlore.dev>
References: <42384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42384#issuecomment-399785471
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42384&attempt_id=7b5da9a8-e37c-46a3-82de-5e73ce815a57)

Attempted: php70Packages.imagick, php71Packages.imagick, php72Packages.imagick, php56Packages.imagick

Partial log (click to expand)
```
/nix/store/pgfhjpxxijnwi0qjryfiv42gzjrpfai6-php-7.2.7/bin/php-config: interpreter directive changed from " /bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
/nix/store/pgfhjpxxijnwi0qjryfiv42gzjrpfai6-php-7.2.7/bin/phpize: interpreter directive changed from "/bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
/nix/store/pgfhjpxxijnwi0qjryfiv42gzjrpfai6-php-7.2.7/lib/build/config.guess: interpreter directive changed from " /bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
/nix/store/pgfhjpxxijnwi0qjryfiv42gzjrpfai6-php-7.2.7/lib/build/config.sub: interpreter directive changed from " /bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
/nix/store/pgfhjpxxijnwi0qjryfiv42gzjrpfai6-php-7.2.7/lib/build/shtool: interpreter directive changed from "/bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
moving /nix/store/pgfhjpxxijnwi0qjryfiv42gzjrpfai6-php-7.2.7/sbin/* to /nix/store/pgfhjpxxijnwi0qjryfiv42gzjrpfai6-php-7.2.7/bin
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/af0x9c3inyz2h8n3ich5kvv10cv7gdhp-php-7.2.7-dev
cannot build derivation '/nix/store/b274hij6r8b089v9010vxarmws19vb79-php-imagick-3.4.3.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/4wszjbyn59pxa8knpnhv9pc2papn0353-php-imagick-3.4.3.drv', '/nix/store/b274hij6r8b089v9010vxarmws19vb79-php-imagick-3.4.3.drv', '/nix/store/cjyck8imm5zcng35s7kgw74mgzvvg2l0-php-imagick-3.4.3.drv', '/nix/store/ncjp9z349y8fphp3qz2551q68dgpqcrg-php-imagick-3.4.3.drv' failed
```
