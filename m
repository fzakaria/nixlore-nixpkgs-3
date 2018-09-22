From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnuradio-[rds,nacl]: 2016-08-27 -> 1.0.0, 2015-11-05 -> 2017-04-10
Date: Sat, 22 Sep 2018 22:35:54 +0000
Message-ID: <47194.c423778217@nixpkgs.nixlore.dev>
In-Reply-To: <47194@nixpkgs.nixlore.dev>
References: <47194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47194#issuecomment-423778217
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47194&attempt_id=086391e2-a6fa-4fb3-9425-488d3f08f235)

Attempted: gnuradio-nacl, gnuradio-rds

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8nsi6w8qgjs1h7n5ps5krchmag0zpyay-gnuradio-rds-1.0.0
shrinking /nix/store/8nsi6w8qgjs1h7n5ps5krchmag0zpyay-gnuradio-rds-1.0.0/lib/libgnuradio-rds-3.7.0git.so.0.0.0
shrinking /nix/store/8nsi6w8qgjs1h7n5ps5krchmag0zpyay-gnuradio-rds-1.0.0/lib/python2.7/site-packages/rds/_rds_swig.so
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8nsi6w8qgjs1h7n5ps5krchmag0zpyay-gnuradio-rds-1.0.0/lib
patching script interpreter paths in /nix/store/8nsi6w8qgjs1h7n5ps5krchmag0zpyay-gnuradio-rds-1.0.0
checking for references to /build in /nix/store/8nsi6w8qgjs1h7n5ps5krchmag0zpyay-gnuradio-rds-1.0.0...
/nix/store/qi7gbrnbajyjgbi0bjg1bfnhxa7ys79y-gnuradio-nacl-2017-04-10
/nix/store/8nsi6w8qgjs1h7n5ps5krchmag0zpyay-gnuradio-rds-1.0.0
```
