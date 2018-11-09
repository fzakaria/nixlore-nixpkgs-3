From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powerdns: 4.1.4 -> 4.1.5
Date: Fri, 09 Nov 2018 12:02:26 +0000
Message-ID: <50013.c437340006@nixpkgs.nixlore.dev>
In-Reply-To: <50013@nixpkgs.nixlore.dev>
References: <50013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50013#issuecomment-437340006
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50013&attempt_id=506c819a-6ba5-4b32-9fb4-84d015fdf244)

Attempted: powerdns

Partial log (click to expand)
```
shrinking /nix/store/g8q0k347m446ba5g5k2mxhp2adg37crq-powerdns-4.1.5/bin/dnspcap2protobuf
shrinking /nix/store/g8q0k347m446ba5g5k2mxhp2adg37crq-powerdns-4.1.5/bin/dnsbulktest
shrinking /nix/store/g8q0k347m446ba5g5k2mxhp2adg37crq-powerdns-4.1.5/bin/pdnsutil
gzipping man pages under /nix/store/g8q0k347m446ba5g5k2mxhp2adg37crq-powerdns-4.1.5/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g8q0k347m446ba5g5k2mxhp2adg37crq-powerdns-4.1.5/lib  /nix/store/g8q0k347m446ba5g5k2mxhp2adg37crq-powerdns-4.1.5/bin  /nix/store/g8q0k347m446ba5g5k2mxhp2adg37crq-powerdns-4.1.5/sbin
patching script interpreter paths in /nix/store/g8q0k347m446ba5g5k2mxhp2adg37crq-powerdns-4.1.5
checking for references to /build in /nix/store/g8q0k347m446ba5g5k2mxhp2adg37crq-powerdns-4.1.5...
moving /nix/store/g8q0k347m446ba5g5k2mxhp2adg37crq-powerdns-4.1.5/sbin/* to /nix/store/g8q0k347m446ba5g5k2mxhp2adg37crq-powerdns-4.1.5/bin
/nix/store/g8q0k347m446ba5g5k2mxhp2adg37crq-powerdns-4.1.5
```
