From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsyslog: 8.38.0 -> 8.39.0
Date: Thu, 08 Nov 2018 22:49:25 +0000
Message-ID: <49951.c437184771@nixpkgs.nixlore.dev>
In-Reply-To: <49951@nixpkgs.nixlore.dev>
References: <49951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49951#issuecomment-437184771
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49951&attempt_id=c8fe1fc5-9a89-4397-9e5f-c6a1494b9f16)

Attempted: rsyslog

Partial log (click to expand)
```
shrinking /nix/store/803gdyj6j0l1jfni7kbbnz0ra3b64836-rsyslog-8.39.0/bin/logctl
shrinking /nix/store/803gdyj6j0l1jfni7kbbnz0ra3b64836-rsyslog-8.39.0/bin/rscryutil
shrinking /nix/store/803gdyj6j0l1jfni7kbbnz0ra3b64836-rsyslog-8.39.0/sbin/rsyslogd
gzipping man pages under /nix/store/803gdyj6j0l1jfni7kbbnz0ra3b64836-rsyslog-8.39.0/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/803gdyj6j0l1jfni7kbbnz0ra3b64836-rsyslog-8.39.0/lib  /nix/store/803gdyj6j0l1jfni7kbbnz0ra3b64836-rsyslog-8.39.0/bin  /nix/store/803gdyj6j0l1jfni7kbbnz0ra3b64836-rsyslog-8.39.0/sbin
patching script interpreter paths in /nix/store/803gdyj6j0l1jfni7kbbnz0ra3b64836-rsyslog-8.39.0
checking for references to /build in /nix/store/803gdyj6j0l1jfni7kbbnz0ra3b64836-rsyslog-8.39.0...
moving /nix/store/803gdyj6j0l1jfni7kbbnz0ra3b64836-rsyslog-8.39.0/sbin/* to /nix/store/803gdyj6j0l1jfni7kbbnz0ra3b64836-rsyslog-8.39.0/bin
/nix/store/803gdyj6j0l1jfni7kbbnz0ra3b64836-rsyslog-8.39.0
```
