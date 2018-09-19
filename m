From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-typing-booster: init at 2.1.1
Date: Wed, 19 Sep 2018 11:44:06 +0000
Message-ID: <46779.c422769793@nixpkgs.nixlore.dev>
In-Reply-To: <46779@nixpkgs.nixlore.dev>
References: <46779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46779#issuecomment-422769793
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46779&attempt_id=ff858a32-b20a-4b66-b291-cb1f7b82e6db)

Attempted: ibus-engines.typing-booster

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/dx498490ylglb6jk5wpdiq6czq1c1cyv-ibus-typing-booster-2.1.1
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dx498490ylglb6jk5wpdiq6czq1c1cyv-ibus-typing-booster-2.1.1/libexec  /nix/store/dx498490ylglb6jk5wpdiq6czq1c1cyv-ibus-typing-booster-2.1.1/bin
patching script interpreter paths in /nix/store/dx498490ylglb6jk5wpdiq6czq1c1cyv-ibus-typing-booster-2.1.1
/nix/store/dx498490ylglb6jk5wpdiq6czq1c1cyv-ibus-typing-booster-2.1.1/libexec/.ibus-engine-typing-booster-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/dx498490ylglb6jk5wpdiq6czq1c1cyv-ibus-typing-booster-2.1.1/libexec/.ibus-setup-typing-booster-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/dx498490ylglb6jk5wpdiq6czq1c1cyv-ibus-typing-booster-2.1.1/bin/.emoji-picker-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/dx498490ylglb6jk5wpdiq6czq1c1cyv-ibus-typing-booster-2.1.1...
building '/nix/store/aa25765r3dc9s6r8q9sxqmg8whnpkjx7-ibus-typing-booster-2.1.1-with-hunspell.drv'...
/nix/store/3dzwr03as988fpbh060sh06qfb7dy7gp-ibus-typing-booster-2.1.1-with-hunspell
```
