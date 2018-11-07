From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gildas: 20181001_b -> 20181101_a
Date: Wed, 07 Nov 2018 08:42:38 +0000
Message-ID: <49834.c436547436@nixpkgs.nixlore.dev>
In-Reply-To: <49834@nixpkgs.nixlore.dev>
References: <49834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49834#issuecomment-436547436
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49834&attempt_id=4c6bf2ae-5303-472c-8cf5-d95ef1861d25)

Attempted: gildas

Partial log (click to expand)
```
shrinking /nix/store/zbhjw78qwzxa8wd93qa4g7gdgiqfdfdd-gildas-20181101_a/libexec/lib/libclassfit.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zbhjw78qwzxa8wd93qa4g7gdgiqfdfdd-gildas-20181101_a/libexec  /nix/store/zbhjw78qwzxa8wd93qa4g7gdgiqfdfdd-gildas-20181101_a/bin
patching script interpreter paths in /nix/store/zbhjw78qwzxa8wd93qa4g7gdgiqfdfdd-gildas-20181101_a
/nix/store/zbhjw78qwzxa8wd93qa4g7gdgiqfdfdd-gildas-20181101_a/libexec/bin/gag-get-interfaces.pl: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/0ingn8cwwnl84i374hcl6nafsm2c5m2p-perl-5.28.0/bin/perl -w"
/nix/store/zbhjw78qwzxa8wd93qa4g7gdgiqfdfdd-gildas-20181101_a/libexec/bin/gag-parse-messages.pl: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/0ingn8cwwnl84i374hcl6nafsm2c5m2p-perl-5.28.0/bin/perl -w"
/nix/store/zbhjw78qwzxa8wd93qa4g7gdgiqfdfdd-gildas-20181101_a/libexec/bin/gag-format-f90.pl: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/0ingn8cwwnl84i374hcl6nafsm2c5m2p-perl-5.28.0/bin/perl -w"
/nix/store/zbhjw78qwzxa8wd93qa4g7gdgiqfdfdd-gildas-20181101_a/bin/gildas-wrapper.sh: interpreter directive changed from "/bin/sh -e" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh -e"
checking for references to /build in /nix/store/zbhjw78qwzxa8wd93qa4g7gdgiqfdfdd-gildas-20181101_a...
/nix/store/zbhjw78qwzxa8wd93qa4g7gdgiqfdfdd-gildas-20181101_a
```
