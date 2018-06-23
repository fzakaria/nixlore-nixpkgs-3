From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syslogng: 3.15.1 -> 3.16.1
Date: Sat, 23 Jun 2018 17:19:39 +0000
Message-ID: <42443.c399694759@nixpkgs.nixlore.dev>
In-Reply-To: <42443@nixpkgs.nixlore.dev>
References: <42443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42443#issuecomment-399694759
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42443&attempt_id=d9406dba-7670-4e21-8cce-67f2412cf4b3)

Attempted: syslogng

Partial log (click to expand)
```
/nix/store/m7w6h2m5dpbq0zclcwqpk5vj4lpgznm9-syslog-ng-3.16.1/sbin/syslog-ng-debun: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/m7w6h2m5dpbq0zclcwqpk5vj4lpgznm9-syslog-ng-3.16.1/bin/update-patterndb: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/m7w6h2m5dpbq0zclcwqpk5vj4lpgznm9-syslog-ng-3.16.1...
moving /nix/store/m7w6h2m5dpbq0zclcwqpk5vj4lpgznm9-syslog-ng-3.16.1/sbin/* to /nix/store/m7w6h2m5dpbq0zclcwqpk5vj4lpgznm9-syslog-ng-3.16.1/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/nhbls9vlhc4qrsxkwlkpsqbwls3sr71f-syslog-ng-3.16.1-man
gzipping man pages under /nix/store/nhbls9vlhc4qrsxkwlkpsqbwls3sr71f-syslog-ng-3.16.1-man/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/nhbls9vlhc4qrsxkwlkpsqbwls3sr71f-syslog-ng-3.16.1-man
checking for references to /build in /nix/store/nhbls9vlhc4qrsxkwlkpsqbwls3sr71f-syslog-ng-3.16.1-man...
/nix/store/m7w6h2m5dpbq0zclcwqpk5vj4lpgznm9-syslog-ng-3.16.1
```
