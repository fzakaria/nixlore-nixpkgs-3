From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdbusmenu-qt: 0.9.3+14 -> 0.9.3+16
Date: Fri, 19 Oct 2018 20:24:31 +0000
Message-ID: <48724.c431488376@nixpkgs.nixlore.dev>
In-Reply-To: <48724@nixpkgs.nixlore.dev>
References: <48724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48724#issuecomment-431488376
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48724&attempt_id=254602c5-0b04-4370-9c1f-b2577e9d77df)

Attempted: heaptrack, kcachegrind

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/85x3gzsrpprjzjbz2sfa19jsyp17jsgi-kcachegrind-18.08.1/bin
patching script interpreter paths in /nix/store/85x3gzsrpprjzjbz2sfa19jsyp17jsgi-kcachegrind-18.08.1
/nix/store/85x3gzsrpprjzjbz2sfa19jsyp17jsgi-kcachegrind-18.08.1/bin/hotshot2calltree: interpreter directive changed from "/var/empty/bin/env python" to "/nix/store/2brlr94ahy3a9mvcjy0qbqpv8zrb7b7s-python-2.7.15/bin/python"
/nix/store/85x3gzsrpprjzjbz2sfa19jsyp17jsgi-kcachegrind-18.08.1/bin/memprof2calltree: interpreter directive changed from "/usr/bin/perl" to "/nix/store/0ingn8cwwnl84i374hcl6nafsm2c5m2p-perl-5.28.0/bin/perl"
/nix/store/85x3gzsrpprjzjbz2sfa19jsyp17jsgi-kcachegrind-18.08.1/bin/pprof2calltree: interpreter directive changed from "/usr/bin/env php" to "/nix/store/9bfqvb4fvajqnnhk58m2g2nqp4cybmm2-php-7.2.11/bin/php"
/nix/store/85x3gzsrpprjzjbz2sfa19jsyp17jsgi-kcachegrind-18.08.1/bin/dprof2calltree: interpreter directive changed from "/usr/bin/perl" to "/nix/store/0ingn8cwwnl84i374hcl6nafsm2c5m2p-perl-5.28.0/bin/perl"
/nix/store/85x3gzsrpprjzjbz2sfa19jsyp17jsgi-kcachegrind-18.08.1/bin/op2calltree: interpreter directive changed from "/usr/bin/perl" to "/nix/store/0ingn8cwwnl84i374hcl6nafsm2c5m2p-perl-5.28.0/bin/perl"
checking for references to /build in /nix/store/85x3gzsrpprjzjbz2sfa19jsyp17jsgi-kcachegrind-18.08.1...
postPatchMkspecs
postPatchMkspecs
```
