From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetds: 1.00.94 -> 1.00.104
Date: Tue, 16 Oct 2018 05:59:26 +0000
Message-ID: <48520.c430111042@nixpkgs.nixlore.dev>
In-Reply-To: <48520@nixpkgs.nixlore.dev>
References: <48520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48520#issuecomment-430111042
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48520&attempt_id=7ff29706-5a38-411f-a8ae-5a3a7cf8d469)

Attempted: freetds

Partial log (click to expand)
```
shrinking /nix/store/2l1hbwydx2fwfqc1jhgymzwjd8rd6y0x-freetds-1.00.104/bin/datacopy
shrinking /nix/store/2l1hbwydx2fwfqc1jhgymzwjd8rd6y0x-freetds-1.00.104/bin/tsql
shrinking /nix/store/2l1hbwydx2fwfqc1jhgymzwjd8rd6y0x-freetds-1.00.104/bin/tdspool
gzipping man pages under /nix/store/2l1hbwydx2fwfqc1jhgymzwjd8rd6y0x-freetds-1.00.104/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2l1hbwydx2fwfqc1jhgymzwjd8rd6y0x-freetds-1.00.104/lib  /nix/store/2l1hbwydx2fwfqc1jhgymzwjd8rd6y0x-freetds-1.00.104/bin
patching script interpreter paths in /nix/store/2l1hbwydx2fwfqc1jhgymzwjd8rd6y0x-freetds-1.00.104
/nix/store/2l1hbwydx2fwfqc1jhgymzwjd8rd6y0x-freetds-1.00.104/bin/osql: interpreter directive changed from " /bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/2l1hbwydx2fwfqc1jhgymzwjd8rd6y0x-freetds-1.00.104...
/nix/store/2l1hbwydx2fwfqc1jhgymzwjd8rd6y0x-freetds-1.00.104
```
