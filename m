From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matomo: 3.5.0 -> 3.5.1
Date: Wed, 06 Jun 2018 07:40:15 +0000
Message-ID: <41540.c394972115@nixpkgs.nixlore.dev>
In-Reply-To: <41540@nixpkgs.nixlore.dev>
References: <41540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41540#issuecomment-394972115
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41540&attempt_id=76e33550-efe4-4268-bf53-c00fa8f9a753)

Attempted: matomo

Partial log (click to expand)
```
post-installation fixup
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/bsiylfkxapy26jwx0rma7ygrhr8x5cg3-matomo-3.5.1/bin
patching script interpreter paths in /nix/store/bsiylfkxapy26jwx0rma7ygrhr8x5cg3-matomo-3.5.1
/nix/store/bsiylfkxapy26jwx0rma7ygrhr8x5cg3-matomo-3.5.1/share/misc/composer/build-xhprof.sh: interpreter directive changed from "/bin/bash" to "/nix/store/9gghkkqhn6v7dvpf2319qvrxkkw03vwr-bash-4.4-p19/bin/bash"
/nix/store/bsiylfkxapy26jwx0rma7ygrhr8x5cg3-matomo-3.5.1/share/misc/composer/clean-xhprof.sh: interpreter directive changed from "/bin/bash" to "/nix/store/9gghkkqhn6v7dvpf2319qvrxkkw03vwr-bash-4.4-p19/bin/bash"
/nix/store/bsiylfkxapy26jwx0rma7ygrhr8x5cg3-matomo-3.5.1/share/misc/cron/archive.sh: interpreter directive changed from "/bin/sh -e" to "/nix/store/9gghkkqhn6v7dvpf2319qvrxkkw03vwr-bash-4.4-p19/bin/sh -e"
/nix/store/bsiylfkxapy26jwx0rma7ygrhr8x5cg3-matomo-3.5.1/share/vendor/pear/archive_tar/sync-php4: interpreter directive changed from "/bin/sh" to "/nix/store/9gghkkqhn6v7dvpf2319qvrxkkw03vwr-bash-4.4-p19/bin/sh"
/nix/store/bsiylfkxapy26jwx0rma7ygrhr8x5cg3-matomo-3.5.1/share/vendor/leafo/lessphp/package.sh: interpreter directive changed from "/bin/sh" to "/nix/store/9gghkkqhn6v7dvpf2319qvrxkkw03vwr-bash-4.4-p19/bin/sh"
/nix/store/bsiylfkxapy26jwx0rma7ygrhr8x5cg3-matomo-3.5.1
```
