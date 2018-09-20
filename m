From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsyslog: 8.37.0 -> 8.38.0
Date: Thu, 20 Sep 2018 12:37:59 +0000
Message-ID: <46968.c423167147@nixpkgs.nixlore.dev>
In-Reply-To: <46968@nixpkgs.nixlore.dev>
References: <46968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46968#issuecomment-423167147
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46968&attempt_id=b172bffa-9b86-4ff2-9520-5c0a245c5bc5)

Attempted: rsyslog

Partial log (click to expand)
```
shrinking /nix/store/pgkzx4qnhlivc5pys3wdp37n0sahyf1g-rsyslog-8.38.0/bin/logctl
shrinking /nix/store/pgkzx4qnhlivc5pys3wdp37n0sahyf1g-rsyslog-8.38.0/bin/rscryutil
shrinking /nix/store/pgkzx4qnhlivc5pys3wdp37n0sahyf1g-rsyslog-8.38.0/sbin/rsyslogd
gzipping man pages under /nix/store/pgkzx4qnhlivc5pys3wdp37n0sahyf1g-rsyslog-8.38.0/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pgkzx4qnhlivc5pys3wdp37n0sahyf1g-rsyslog-8.38.0/lib  /nix/store/pgkzx4qnhlivc5pys3wdp37n0sahyf1g-rsyslog-8.38.0/bin  /nix/store/pgkzx4qnhlivc5pys3wdp37n0sahyf1g-rsyslog-8.38.0/sbin
patching script interpreter paths in /nix/store/pgkzx4qnhlivc5pys3wdp37n0sahyf1g-rsyslog-8.38.0
checking for references to /build in /nix/store/pgkzx4qnhlivc5pys3wdp37n0sahyf1g-rsyslog-8.38.0...
moving /nix/store/pgkzx4qnhlivc5pys3wdp37n0sahyf1g-rsyslog-8.38.0/sbin/* to /nix/store/pgkzx4qnhlivc5pys3wdp37n0sahyf1g-rsyslog-8.38.0/bin
/nix/store/pgkzx4qnhlivc5pys3wdp37n0sahyf1g-rsyslog-8.38.0
```
