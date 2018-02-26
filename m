From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drush: 6.1.0 -> 8.1.16
Date: Mon, 26 Feb 2018 05:00:20 +0000
Message-ID: <35614.c368390586@nixpkgs.nixlore.dev>
In-Reply-To: <35614@nixpkgs.nixlore.dev>
References: <35614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35614#issuecomment-368390586
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35614&attempt_id=05666d13-869e-45b8-a6e4-4d9ef48395c7)

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/s0dqdxyfh4zvriwjhmdxfznn2ax4jimr-drush-8.1.16/bin
patching script interpreter paths in /nix/store/s0dqdxyfh4zvriwjhmdxfznn2ax4jimr-drush-8.1.16
/nix/store/s0dqdxyfh4zvriwjhmdxfznn2ax4jimr-drush-8.1.16/src/.drush-wrapped: interpreter directive changed from "/usr/bin/env php" to "/nix/store/1n291ix51dln925k99hhqbgb75g1izn3-php-7.2.2/bin/php"
/nix/store/s0dqdxyfh4zvriwjhmdxfznn2ax4jimr-drush-8.1.16/src/misc/windrush_build/windrush_build: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/s0dqdxyfh4zvriwjhmdxfznn2ax4jimr-drush-8.1.16/src/examples/git-bisect.example.sh: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/s0dqdxyfh4zvriwjhmdxfznn2ax4jimr-drush-8.1.16/src/examples/drush.wrapper: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/s0dqdxyfh4zvriwjhmdxfznn2ax4jimr-drush-8.1.16/src/drush.php: interpreter directive changed from "/usr/bin/env php" to "/nix/store/1n291ix51dln925k99hhqbgb75g1izn3-php-7.2.2/bin/php"
/nix/store/s0dqdxyfh4zvriwjhmdxfznn2ax4jimr-drush-8.1.16/src/drush.launcher: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/s0dqdxyfh4zvriwjhmdxfznn2ax4jimr-drush-8.1.16...
/nix/store/s0dqdxyfh4zvriwjhmdxfznn2ax4jimr-drush-8.1.16
```
