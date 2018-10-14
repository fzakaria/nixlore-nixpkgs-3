From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sslmate: 1.6.0 -> 1.7.0
Date: Sun, 14 Oct 2018 02:17:19 +0000
Message-ID: <48364.c429590547@nixpkgs.nixlore.dev>
In-Reply-To: <48364@nixpkgs.nixlore.dev>
References: <48364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48364#issuecomment-429590547
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48364&attempt_id=f2d6bae8-0ef5-4a0b-9527-157cd82f1274)

Attempted: sslmate

Partial log (click to expand)
```
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/58pnibq3hhc7nq54w6aaf8ah330s6yx6-sslmate-1.7.0/libexec  /nix/store/58pnibq3hhc7nq54w6aaf8ah330s6yx6-sslmate-1.7.0/bin
patching script interpreter paths in /nix/store/58pnibq3hhc7nq54w6aaf8ah330s6yx6-sslmate-1.7.0
/nix/store/58pnibq3hhc7nq54w6aaf8ah330s6yx6-sslmate-1.7.0/libexec/sslmate/approval/dns/digitalocean: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/inx7qw2cxjhz23x7ibn7fj7mdryhr81h-perl-5.28.0/bin/perl"
/nix/store/58pnibq3hhc7nq54w6aaf8ah330s6yx6-sslmate-1.7.0/libexec/sslmate/approval/dns/dnsimple: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/inx7qw2cxjhz23x7ibn7fj7mdryhr81h-perl-5.28.0/bin/perl"
/nix/store/58pnibq3hhc7nq54w6aaf8ah330s6yx6-sslmate-1.7.0/libexec/sslmate/approval/dns/cloudflare: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/inx7qw2cxjhz23x7ibn7fj7mdryhr81h-perl-5.28.0/bin/perl"
/nix/store/58pnibq3hhc7nq54w6aaf8ah330s6yx6-sslmate-1.7.0/libexec/sslmate/approval/http/documentroot: interpreter directive changed from "/bin/sh -e" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh -e"
/nix/store/58pnibq3hhc7nq54w6aaf8ah330s6yx6-sslmate-1.7.0/bin/.sslmate-wrapped: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/inx7qw2cxjhz23x7ibn7fj7mdryhr81h-perl-5.28.0/bin/perl"
checking for references to /build in /nix/store/58pnibq3hhc7nq54w6aaf8ah330s6yx6-sslmate-1.7.0...
/nix/store/58pnibq3hhc7nq54w6aaf8ah330s6yx6-sslmate-1.7.0
```
