From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syslogng: 3.16.1 -> 3.17.2
Date: Thu, 16 Aug 2018 19:07:09 +0000
Message-ID: <45131.c413652682@nixpkgs.nixlore.dev>
In-Reply-To: <45131@nixpkgs.nixlore.dev>
References: <45131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45131#issuecomment-413652682
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45131&attempt_id=bb695477-c8d9-48a6-b05a-5f3f27658fda)

Attempted: syslogng

Partial log (click to expand)
```
/nix/store/bxzp16biny8zjr40s2jyla7x1spbyj9b-syslog-ng-3.17.2/sbin/syslog-ng-debun: interpreter directive changed from "/bin/sh" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh"
/nix/store/bxzp16biny8zjr40s2jyla7x1spbyj9b-syslog-ng-3.17.2/bin/update-patterndb: interpreter directive changed from "/bin/sh" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/bxzp16biny8zjr40s2jyla7x1spbyj9b-syslog-ng-3.17.2...
moving /nix/store/bxzp16biny8zjr40s2jyla7x1spbyj9b-syslog-ng-3.17.2/sbin/* to /nix/store/bxzp16biny8zjr40s2jyla7x1spbyj9b-syslog-ng-3.17.2/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/s3mfx4m2jf2x1bwz0s6j94589hawg79w-syslog-ng-3.17.2-man
gzipping man pages under /nix/store/s3mfx4m2jf2x1bwz0s6j94589hawg79w-syslog-ng-3.17.2-man/share/man/
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/s3mfx4m2jf2x1bwz0s6j94589hawg79w-syslog-ng-3.17.2-man
checking for references to /build in /nix/store/s3mfx4m2jf2x1bwz0s6j94589hawg79w-syslog-ng-3.17.2-man...
/nix/store/bxzp16biny8zjr40s2jyla7x1spbyj9b-syslog-ng-3.17.2
```
