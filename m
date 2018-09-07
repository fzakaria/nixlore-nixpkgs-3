From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matomo: 3.5.1 -> 3.6.0
Date: Fri, 07 Sep 2018 00:25:32 +0000
Message-ID: <46242.c419282413@nixpkgs.nixlore.dev>
In-Reply-To: <46242@nixpkgs.nixlore.dev>
References: <46242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46242#issuecomment-419282413
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46242&attempt_id=35e2fe0c-192f-434a-8200-2cd809750e7a)

Attempted: matomo

Partial log (click to expand)
```
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2v5kacr96857dg2scdr9n5jiwjn9hzks-matomo-3.6.0/bin
patching script interpreter paths in /nix/store/2v5kacr96857dg2scdr9n5jiwjn9hzks-matomo-3.6.0
/nix/store/2v5kacr96857dg2scdr9n5jiwjn9hzks-matomo-3.6.0/share/vendor/pear/archive_tar/sync-php4: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/2v5kacr96857dg2scdr9n5jiwjn9hzks-matomo-3.6.0/share/vendor/leafo/lessphp/package.sh: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/2v5kacr96857dg2scdr9n5jiwjn9hzks-matomo-3.6.0/share/misc/cron/archive.sh: interpreter directive changed from "/bin/sh -e" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh -e"
/nix/store/2v5kacr96857dg2scdr9n5jiwjn9hzks-matomo-3.6.0/share/misc/composer/clean-xhprof.sh: interpreter directive changed from "/bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
/nix/store/2v5kacr96857dg2scdr9n5jiwjn9hzks-matomo-3.6.0/share/misc/composer/build-xhprof.sh: interpreter directive changed from "/bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/2v5kacr96857dg2scdr9n5jiwjn9hzks-matomo-3.6.0...
/nix/store/2v5kacr96857dg2scdr9n5jiwjn9hzks-matomo-3.6.0
```
