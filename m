From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syslogng: 3.15.1 -> 3.16.1
Date: Sat, 23 Jun 2018 16:52:35 +0000
Message-ID: <42443.c399692632@nixpkgs.nixlore.dev>
In-Reply-To: <42443@nixpkgs.nixlore.dev>
References: <42443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42443#issuecomment-399692632
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42443&attempt_id=4783d736-4450-4dfc-99ab-1274b7d0eec8)

Attempted: syslogng

Partial log (click to expand)
```
/nix/store/dghgyvlqdpivkna2279lfxk0d8glfdsh-syslog-ng-3.16.1/bin/update-patterndb: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/dghgyvlqdpivkna2279lfxk0d8glfdsh-syslog-ng-3.16.1/sbin/syslog-ng-debun: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/dghgyvlqdpivkna2279lfxk0d8glfdsh-syslog-ng-3.16.1...
moving /nix/store/dghgyvlqdpivkna2279lfxk0d8glfdsh-syslog-ng-3.16.1/sbin/* to /nix/store/dghgyvlqdpivkna2279lfxk0d8glfdsh-syslog-ng-3.16.1/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/8cidiks1wy28r5rpmj5jn6plmz33djxz-syslog-ng-3.16.1-man
gzipping man pages under /nix/store/8cidiks1wy28r5rpmj5jn6plmz33djxz-syslog-ng-3.16.1-man/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/8cidiks1wy28r5rpmj5jn6plmz33djxz-syslog-ng-3.16.1-man
checking for references to /build in /nix/store/8cidiks1wy28r5rpmj5jn6plmz33djxz-syslog-ng-3.16.1-man...
/nix/store/dghgyvlqdpivkna2279lfxk0d8glfdsh-syslog-ng-3.16.1
```
