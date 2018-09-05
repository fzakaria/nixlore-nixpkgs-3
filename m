From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gildas: fix build failures
Date: Wed, 05 Sep 2018 13:22:57 +0000
Message-ID: <46095.c418728578@nixpkgs.nixlore.dev>
In-Reply-To: <46095@nixpkgs.nixlore.dev>
References: <46095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46095#issuecomment-418728578
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46095&attempt_id=1a6d4452-67a2-4958-8884-bbd91c8f06af)

Attempted: gildas

Partial log (click to expand)
```
shrinking /nix/store/49bcdnkv34fsm7kriyns3lmr6ga98raz-gildas-20180801_a/libexec/lib/libimbfits.so
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/49bcdnkv34fsm7kriyns3lmr6ga98raz-gildas-20180801_a/libexec  /nix/store/49bcdnkv34fsm7kriyns3lmr6ga98raz-gildas-20180801_a/bin
patching script interpreter paths in /nix/store/49bcdnkv34fsm7kriyns3lmr6ga98raz-gildas-20180801_a
/nix/store/49bcdnkv34fsm7kriyns3lmr6ga98raz-gildas-20180801_a/libexec/bin/gag-parse-messages.pl: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/p3cg3qswdvq6vdjigs83did8km5dlqk7-perl-5.28.0/bin/perl -w"
/nix/store/49bcdnkv34fsm7kriyns3lmr6ga98raz-gildas-20180801_a/libexec/bin/gag-get-interfaces.pl: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/p3cg3qswdvq6vdjigs83did8km5dlqk7-perl-5.28.0/bin/perl -w"
/nix/store/49bcdnkv34fsm7kriyns3lmr6ga98raz-gildas-20180801_a/libexec/bin/gag-format-f90.pl: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/p3cg3qswdvq6vdjigs83did8km5dlqk7-perl-5.28.0/bin/perl -w"
/nix/store/49bcdnkv34fsm7kriyns3lmr6ga98raz-gildas-20180801_a/bin/gildas-wrapper.sh: interpreter directive changed from "/bin/sh -e" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh -e"
checking for references to /build in /nix/store/49bcdnkv34fsm7kriyns3lmr6ga98raz-gildas-20180801_a...
/nix/store/49bcdnkv34fsm7kriyns3lmr6ga98raz-gildas-20180801_a
```
