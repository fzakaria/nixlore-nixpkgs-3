From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] at: 3.1.20 -> 3.1.23
Date: Fri, 31 Aug 2018 06:04:33 +0000
Message-ID: <45847.c417561372@nixpkgs.nixlore.dev>
In-Reply-To: <45847@nixpkgs.nixlore.dev>
References: <45847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45847#issuecomment-417561372
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45847&attempt_id=53bac4ec-5ee6-49eb-a686-ce2a2a490015)

Attempted: at

Partial log (click to expand)
```
shrinking /nix/store/jbg7jgz2r75ww9jklzia44v7siyni81k-at-3.1.23/bin/at
gzipping man pages under /nix/store/jbg7jgz2r75ww9jklzia44v7siyni81k-at-3.1.23/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jbg7jgz2r75ww9jklzia44v7siyni81k-at-3.1.23/bin  /nix/store/jbg7jgz2r75ww9jklzia44v7siyni81k-at-3.1.23/sbin
patching script interpreter paths in /nix/store/jbg7jgz2r75ww9jklzia44v7siyni81k-at-3.1.23
/nix/store/jbg7jgz2r75ww9jklzia44v7siyni81k-at-3.1.23/sbin/atrun: interpreter directive changed from " /bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/jbg7jgz2r75ww9jklzia44v7siyni81k-at-3.1.23/bin/batch: interpreter directive changed from " /bin/sh -e" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh -e"
checking for references to /build in /nix/store/jbg7jgz2r75ww9jklzia44v7siyni81k-at-3.1.23...
moving /nix/store/jbg7jgz2r75ww9jklzia44v7siyni81k-at-3.1.23/sbin/* to /nix/store/jbg7jgz2r75ww9jklzia44v7siyni81k-at-3.1.23/bin
/nix/store/jbg7jgz2r75ww9jklzia44v7siyni81k-at-3.1.23
```
