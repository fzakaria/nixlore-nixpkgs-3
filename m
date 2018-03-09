From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hivex: 1.3.14 -> 1.3.15
Date: Fri, 09 Mar 2018 02:42:24 +0000
Message-ID: <36594.c371695465@nixpkgs.nixlore.dev>
In-Reply-To: <36594@nixpkgs.nixlore.dev>
References: <36594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36594#issuecomment-371695465
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36594&attempt_id=72a169cd-2956-457e-a70c-68e527e7ddf5)

Partial log (click to expand)
```
shrinking /nix/store/i73ksxx7rd6dfwiasx7xacm4pvskprpv-hivex-1.3.15/bin/.hivexml-wrapped
shrinking /nix/store/i73ksxx7rd6dfwiasx7xacm4pvskprpv-hivex-1.3.15/lib/perl5/site_perl/5.24.3/x86_64-linux-thread-multi/auto/Win/Hivex/Hivex.so
shrinking /nix/store/i73ksxx7rd6dfwiasx7xacm4pvskprpv-hivex-1.3.15/lib/libhivex.so.0.0.0
gzipping man pages under /nix/store/i73ksxx7rd6dfwiasx7xacm4pvskprpv-hivex-1.3.15/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/i73ksxx7rd6dfwiasx7xacm4pvskprpv-hivex-1.3.15/lib  /nix/store/i73ksxx7rd6dfwiasx7xacm4pvskprpv-hivex-1.3.15/bin 
patching script interpreter paths in /nix/store/i73ksxx7rd6dfwiasx7xacm4pvskprpv-hivex-1.3.15
/nix/store/i73ksxx7rd6dfwiasx7xacm4pvskprpv-hivex-1.3.15/bin/.hivexget-wrapped: interpreter directive changed from "/bin/bash -" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash -"
/nix/store/i73ksxx7rd6dfwiasx7xacm4pvskprpv-hivex-1.3.15/bin/.hivexregedit-wrapped: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/s029gmjpgvm776wfb56naqny9qja9339-perl-5.24.3/bin/perl"
checking for references to /tmp/nix-build-hivex-1.3.15.drv-0 in /nix/store/i73ksxx7rd6dfwiasx7xacm4pvskprpv-hivex-1.3.15...
```
