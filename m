From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sslmate: 1.6.0 -> 1.7.0
Date: Sun, 14 Oct 2018 02:17:16 +0000
Message-ID: <48364.c429590545@nixpkgs.nixlore.dev>
In-Reply-To: <48364@nixpkgs.nixlore.dev>
References: <48364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48364#issuecomment-429590545
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48364&attempt_id=bd016438-1ca5-4c31-87ff-5805da551779)

Attempted: sslmate

Partial log (click to expand)
```
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/40bxylddcy250fgh723qdds12bmnkzid-sslmate-1.7.0/libexec  /nix/store/40bxylddcy250fgh723qdds12bmnkzid-sslmate-1.7.0/bin
patching script interpreter paths in /nix/store/40bxylddcy250fgh723qdds12bmnkzid-sslmate-1.7.0
/nix/store/40bxylddcy250fgh723qdds12bmnkzid-sslmate-1.7.0/libexec/sslmate/approval/dns/dnsimple: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/zn273apzyinrd1cbrp6b8b3zgfwwl0s1-perl-5.28.0/bin/perl"
/nix/store/40bxylddcy250fgh723qdds12bmnkzid-sslmate-1.7.0/libexec/sslmate/approval/dns/digitalocean: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/zn273apzyinrd1cbrp6b8b3zgfwwl0s1-perl-5.28.0/bin/perl"
/nix/store/40bxylddcy250fgh723qdds12bmnkzid-sslmate-1.7.0/libexec/sslmate/approval/dns/cloudflare: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/zn273apzyinrd1cbrp6b8b3zgfwwl0s1-perl-5.28.0/bin/perl"
/nix/store/40bxylddcy250fgh723qdds12bmnkzid-sslmate-1.7.0/libexec/sslmate/approval/http/documentroot: interpreter directive changed from "/bin/sh -e" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh -e"
/nix/store/40bxylddcy250fgh723qdds12bmnkzid-sslmate-1.7.0/bin/.sslmate-wrapped: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/zn273apzyinrd1cbrp6b8b3zgfwwl0s1-perl-5.28.0/bin/perl"
checking for references to /build in /nix/store/40bxylddcy250fgh723qdds12bmnkzid-sslmate-1.7.0...
/nix/store/40bxylddcy250fgh723qdds12bmnkzid-sslmate-1.7.0
```
