From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drush: 6.1.0 -> 8.1.16
Date: Mon, 26 Feb 2018 04:22:20 +0000
Message-ID: <35614.c368386444@nixpkgs.nixlore.dev>
In-Reply-To: <35614@nixpkgs.nixlore.dev>
References: <35614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35614#issuecomment-368386444
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35614&attempt_id=21a2cd11-fa90-4f51-ad7c-1ea2e635e868)

Partial log (click to expand)
```
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/j5zl6fb0mwxj8gmj4w6mhi0waj6gc5sb-drush-8.1.16/bin
patching script interpreter paths in /nix/store/j5zl6fb0mwxj8gmj4w6mhi0waj6gc5sb-drush-8.1.16
/nix/store/j5zl6fb0mwxj8gmj4w6mhi0waj6gc5sb-drush-8.1.16/src/.drush-wrapped: interpreter directive changed from "/usr/bin/env php" to "/nix/store/bf9drb5y86gg218a5j16lxkavp3r0wdv-php-7.2.2/bin/php"
/nix/store/j5zl6fb0mwxj8gmj4w6mhi0waj6gc5sb-drush-8.1.16/src/drush.launcher: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/j5zl6fb0mwxj8gmj4w6mhi0waj6gc5sb-drush-8.1.16/src/drush.php: interpreter directive changed from "/usr/bin/env php" to "/nix/store/bf9drb5y86gg218a5j16lxkavp3r0wdv-php-7.2.2/bin/php"
/nix/store/j5zl6fb0mwxj8gmj4w6mhi0waj6gc5sb-drush-8.1.16/src/examples/drush.wrapper: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/j5zl6fb0mwxj8gmj4w6mhi0waj6gc5sb-drush-8.1.16/src/examples/git-bisect.example.sh: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/j5zl6fb0mwxj8gmj4w6mhi0waj6gc5sb-drush-8.1.16/src/misc/windrush_build/windrush_build: interpreter directive changed from "/bin/bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/j5zl6fb0mwxj8gmj4w6mhi0waj6gc5sb-drush-8.1.16
```
