From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syslogng: 3.17.2 -> 3.18.1
Date: Tue, 23 Oct 2018 14:50:10 +0000
Message-ID: <48883.c432279149@nixpkgs.nixlore.dev>
In-Reply-To: <48883@nixpkgs.nixlore.dev>
References: <48883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48883#issuecomment-432279149
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48883&attempt_id=a8d1d8bb-d5b8-4e27-a999-b690133d93e1)

Attempted: syslogng

Partial log (click to expand)
```
/nix/store/arfadi0hg5sqvgk47z3wcbrc07jkqkpq-syslog-ng-3.18.1/bin/update-patterndb: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/arfadi0hg5sqvgk47z3wcbrc07jkqkpq-syslog-ng-3.18.1/sbin/syslog-ng-debun: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/arfadi0hg5sqvgk47z3wcbrc07jkqkpq-syslog-ng-3.18.1...
moving /nix/store/arfadi0hg5sqvgk47z3wcbrc07jkqkpq-syslog-ng-3.18.1/sbin/* to /nix/store/arfadi0hg5sqvgk47z3wcbrc07jkqkpq-syslog-ng-3.18.1/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/1fyphmbd07f86dj6p69wqwadiysdwcva-syslog-ng-3.18.1-man
gzipping man pages under /nix/store/1fyphmbd07f86dj6p69wqwadiysdwcva-syslog-ng-3.18.1-man/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/1fyphmbd07f86dj6p69wqwadiysdwcva-syslog-ng-3.18.1-man
checking for references to /build in /nix/store/1fyphmbd07f86dj6p69wqwadiysdwcva-syslog-ng-3.18.1-man...
/nix/store/arfadi0hg5sqvgk47z3wcbrc07jkqkpq-syslog-ng-3.18.1
```
