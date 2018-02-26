From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drush: 6.1.0 -> 8.1.16
Date: Mon, 26 Feb 2018 05:04:58 +0000
Message-ID: <35614.c368391181@nixpkgs.nixlore.dev>
In-Reply-To: <35614@nixpkgs.nixlore.dev>
References: <35614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35614#issuecomment-368391181
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35614&attempt_id=7593d517-8b4c-4535-a6f9-651eb54ea194)

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/flbrvbi6y2jf3csc7a3phl98hpna716m-drush-8.1.16/bin 
patching script interpreter paths in /nix/store/flbrvbi6y2jf3csc7a3phl98hpna716m-drush-8.1.16
/nix/store/flbrvbi6y2jf3csc7a3phl98hpna716m-drush-8.1.16/src/drush.php: interpreter directive changed from "/usr/bin/env php" to "/nix/store/l1bw75fakjkafc2a5l8hxmg6sk4dffi0-php-7.2.2/bin/php"
/nix/store/flbrvbi6y2jf3csc7a3phl98hpna716m-drush-8.1.16/src/drush.launcher: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/flbrvbi6y2jf3csc7a3phl98hpna716m-drush-8.1.16/src/examples/drush.wrapper: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/flbrvbi6y2jf3csc7a3phl98hpna716m-drush-8.1.16/src/examples/git-bisect.example.sh: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/flbrvbi6y2jf3csc7a3phl98hpna716m-drush-8.1.16/src/misc/windrush_build/windrush_build: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/flbrvbi6y2jf3csc7a3phl98hpna716m-drush-8.1.16/src/.drush-wrapped: interpreter directive changed from "/usr/bin/env php" to "/nix/store/l1bw75fakjkafc2a5l8hxmg6sk4dffi0-php-7.2.2/bin/php"
checking for references to /tmp/nix-build-drush-8.1.16.drv-0 in /nix/store/flbrvbi6y2jf3csc7a3phl98hpna716m-drush-8.1.16...
/nix/store/flbrvbi6y2jf3csc7a3phl98hpna716m-drush-8.1.16
```
