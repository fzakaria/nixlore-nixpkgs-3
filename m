From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipv6calc: 1.0.0 -> 1.1.0
Date: Tue, 16 Oct 2018 03:52:51 +0000
Message-ID: <48500.c430091665@nixpkgs.nixlore.dev>
In-Reply-To: <48500@nixpkgs.nixlore.dev>
References: <48500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48500#issuecomment-430091665
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48500&attempt_id=954386a1-5608-4057-9121-b3f3cfc429df)

Attempted: ipv6calc

Partial log (click to expand)
```
/nix/store/7qd4124px7h117wslil7w8v6359m8cmk-ipv6calc-1.1.0/share/ipv6calc/tools/ipv6calc-create-registry-list-ipv6.pl: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/zn273apzyinrd1cbrp6b8b3zgfwwl0s1-perl-5.28.0/bin/perl -w"
/nix/store/7qd4124px7h117wslil7w8v6359m8cmk-ipv6calc-1.1.0/share/ipv6calc/tools/ipv6calc-create-registry-list-ipv4.pl: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/zn273apzyinrd1cbrp6b8b3zgfwwl0s1-perl-5.28.0/bin/perl -w"
/nix/store/7qd4124px7h117wslil7w8v6359m8cmk-ipv6calc-1.1.0/share/ipv6calc/tools/DBIP-generate-db.pl: interpreter directive changed from "/usr/bin/perl -W" to "/nix/store/zn273apzyinrd1cbrp6b8b3zgfwwl0s1-perl-5.28.0/bin/perl -W"
/nix/store/7qd4124px7h117wslil7w8v6359m8cmk-ipv6calc-1.1.0/share/ipv6calc/tools/ipv6calc-update-registries.sh: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/7qd4124px7h117wslil7w8v6359m8cmk-ipv6calc-1.1.0/share/ipv6calc/tools/ipv6calc-registries-check-run-create.sh: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/7qd4124px7h117wslil7w8v6359m8cmk-ipv6calc-1.1.0/share/ipv6calc/tools/ipv6calc-db-update.sh: interpreter directive changed from "/bin/bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
/nix/store/7qd4124px7h117wslil7w8v6359m8cmk-ipv6calc-1.1.0/share/ipv6calc/tools/IP2Location-update.sh: interpreter directive changed from "/bin/bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
/nix/store/7qd4124px7h117wslil7w8v6359m8cmk-ipv6calc-1.1.0/share/ipv6calc/tools/GeoIP-update.sh: interpreter directive changed from "/bin/bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
/nix/store/7qd4124px7h117wslil7w8v6359m8cmk-ipv6calc-1.1.0/share/ipv6calc/tools/DBIP-update.sh: interpreter directive changed from "/bin/bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/7qd4124px7h117wslil7w8v6359m8cmk-ipv6calc-1.1.0...
```
