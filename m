From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: 5.6.1 -> 5.6.2
Date: Sat, 15 Sep 2018 05:31:55 +0000
Message-ID: <46683.c421532727@nixpkgs.nixlore.dev>
In-Reply-To: <46683@nixpkgs.nixlore.dev>
References: <46683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46683#issuecomment-421532727
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46683&attempt_id=4720a493-ee62-45c0-bb55-460a6ffa9386)

Attempted: zsh

Partial log (click to expand)
```
shrinking /nix/store/aq4cp5p70ndjk3vjm9hyys8k1xqlpr8l-zsh-5.6.2/lib/zsh/5.6.2/zsh/rlimits.so
shrinking /nix/store/aq4cp5p70ndjk3vjm9hyys8k1xqlpr8l-zsh-5.6.2/bin/zsh
shrinking /nix/store/aq4cp5p70ndjk3vjm9hyys8k1xqlpr8l-zsh-5.6.2/bin/zsh-5.6.2
gzipping man pages under /nix/store/aq4cp5p70ndjk3vjm9hyys8k1xqlpr8l-zsh-5.6.2/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/aq4cp5p70ndjk3vjm9hyys8k1xqlpr8l-zsh-5.6.2/lib  /nix/store/aq4cp5p70ndjk3vjm9hyys8k1xqlpr8l-zsh-5.6.2/bin
patching script interpreter paths in /nix/store/aq4cp5p70ndjk3vjm9hyys8k1xqlpr8l-zsh-5.6.2
/nix/store/aq4cp5p70ndjk3vjm9hyys8k1xqlpr8l-zsh-5.6.2/share/zsh/5.6.2/functions/harden: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/aq4cp5p70ndjk3vjm9hyys8k1xqlpr8l-zsh-5.6.2...
/nix/store/aq4cp5p70ndjk3vjm9hyys8k1xqlpr8l-zsh-5.6.2
```
