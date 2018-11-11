From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetds: enable odbcSupport by default
Date: Sun, 11 Nov 2018 01:03:10 +0000
Message-ID: <49975.c437634737@nixpkgs.nixlore.dev>
In-Reply-To: <49975@nixpkgs.nixlore.dev>
References: <49975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49975#issuecomment-437634737
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49975&attempt_id=2a14d767-d6d3-4891-a380-3ed864fbf79b)

Attempted: freetds

Partial log (click to expand)
```
shrinking /nix/store/bzg6mjbz4hp710vhv1pi7lrbwl6jwsgf-freetds-1.00.94/bin/tsql
shrinking /nix/store/bzg6mjbz4hp710vhv1pi7lrbwl6jwsgf-freetds-1.00.94/bin/defncopy
shrinking /nix/store/bzg6mjbz4hp710vhv1pi7lrbwl6jwsgf-freetds-1.00.94/bin/tdspool
gzipping man pages under /nix/store/bzg6mjbz4hp710vhv1pi7lrbwl6jwsgf-freetds-1.00.94/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bzg6mjbz4hp710vhv1pi7lrbwl6jwsgf-freetds-1.00.94/lib  /nix/store/bzg6mjbz4hp710vhv1pi7lrbwl6jwsgf-freetds-1.00.94/bin
patching script interpreter paths in /nix/store/bzg6mjbz4hp710vhv1pi7lrbwl6jwsgf-freetds-1.00.94
/nix/store/bzg6mjbz4hp710vhv1pi7lrbwl6jwsgf-freetds-1.00.94/bin/osql: interpreter directive changed from " /bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/bzg6mjbz4hp710vhv1pi7lrbwl6jwsgf-freetds-1.00.94...
/nix/store/bzg6mjbz4hp710vhv1pi7lrbwl6jwsgf-freetds-1.00.94
```
