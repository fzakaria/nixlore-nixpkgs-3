From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 5.2.1 -> 5.2.2
Date: Wed, 25 Jul 2018 15:29:03 +0000
Message-ID: <44093.c407795494@nixpkgs.nixlore.dev>
In-Reply-To: <44093@nixpkgs.nixlore.dev>
References: <44093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44093#issuecomment-407795494
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44093&attempt_id=3581faae-c430-40db-b945-9255e247b4a7)

Attempted: grafana

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/z799ghrq64bqsvx3fbgi9n2p17gy63mq-grafana-5.2.2-bin
shrinking /nix/store/z799ghrq64bqsvx3fbgi9n2p17gy63mq-grafana-5.2.2-bin/bin/grafana-server
shrinking /nix/store/z799ghrq64bqsvx3fbgi9n2p17gy63mq-grafana-5.2.2-bin/bin/build
shrinking /nix/store/z799ghrq64bqsvx3fbgi9n2p17gy63mq-grafana-5.2.2-bin/bin/grafana-cli
strip is /nix/store/a245zacjzf3qw0davhvlfarihcy2yyrc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z799ghrq64bqsvx3fbgi9n2p17gy63mq-grafana-5.2.2-bin/bin
patching script interpreter paths in /nix/store/z799ghrq64bqsvx3fbgi9n2p17gy63mq-grafana-5.2.2-bin
checking for references to /build in /nix/store/z799ghrq64bqsvx3fbgi9n2p17gy63mq-grafana-5.2.2-bin...
strip is /nix/store/a245zacjzf3qw0davhvlfarihcy2yyrc-binutils-2.30/bin/strip
```
