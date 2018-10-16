From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipv6calc: 1.0.0 -> 1.1.0
Date: Tue, 16 Oct 2018 03:53:17 +0000
Message-ID: <48500.c430091745@nixpkgs.nixlore.dev>
In-Reply-To: <48500@nixpkgs.nixlore.dev>
References: <48500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48500#issuecomment-430091745
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48500&attempt_id=2f0f38c4-57ed-4fa8-98a4-c84c5214d031)

Attempted: ipv6calc

Partial log (click to expand)
```
/nix/store/n6icbvvgq4k32rw8az9lrbbbf98xqhbv-ipv6calc-1.1.0/share/ipv6calc/tools/ipv6calc-create-registry-list-ipv4.pl: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/inx7qw2cxjhz23x7ibn7fj7mdryhr81h-perl-5.28.0/bin/perl -w"
/nix/store/n6icbvvgq4k32rw8az9lrbbbf98xqhbv-ipv6calc-1.1.0/share/ipv6calc/tools/IP2Location-update.sh: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/n6icbvvgq4k32rw8az9lrbbbf98xqhbv-ipv6calc-1.1.0/share/ipv6calc/tools/ipv6calc-create-registry-list-ipv6.pl: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/inx7qw2cxjhz23x7ibn7fj7mdryhr81h-perl-5.28.0/bin/perl -w"
/nix/store/n6icbvvgq4k32rw8az9lrbbbf98xqhbv-ipv6calc-1.1.0/share/ipv6calc/tools/ipv6calc-update-registries.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/n6icbvvgq4k32rw8az9lrbbbf98xqhbv-ipv6calc-1.1.0/share/ipv6calc/tools/GeoIP-update.sh: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/n6icbvvgq4k32rw8az9lrbbbf98xqhbv-ipv6calc-1.1.0/share/ipv6calc/tools/DBIP-update.sh: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/n6icbvvgq4k32rw8az9lrbbbf98xqhbv-ipv6calc-1.1.0/share/ipv6calc/tools/ipv6calc-registries-check-run-create.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/n6icbvvgq4k32rw8az9lrbbbf98xqhbv-ipv6calc-1.1.0/share/ipv6calc/tools/DBIP-generate-db.pl: interpreter directive changed from "/usr/bin/perl -W" to "/nix/store/inx7qw2cxjhz23x7ibn7fj7mdryhr81h-perl-5.28.0/bin/perl -W"
checking for references to /build in /nix/store/n6icbvvgq4k32rw8az9lrbbbf98xqhbv-ipv6calc-1.1.0...
/nix/store/n6icbvvgq4k32rw8az9lrbbbf98xqhbv-ipv6calc-1.1.0
```
