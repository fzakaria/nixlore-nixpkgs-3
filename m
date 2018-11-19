From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hwinfo: 21.60 -> 21.62
Date: Mon, 19 Nov 2018 14:40:53 +0000
Message-ID: <50727.c439914956@nixpkgs.nixlore.dev>
In-Reply-To: <50727@nixpkgs.nixlore.dev>
References: <50727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50727#issuecomment-439914956
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50727&attempt_id=3e161be1-1689-4229-98a2-ac0de650d2da)

Attempted: hwinfo

Partial log (click to expand)
```
shrinking /nix/store/blddg3i1ykj9gslwhc1r7hpqx9vm39a1-hwinfo-21.62/bin/hwinfo
shrinking /nix/store/blddg3i1ykj9gslwhc1r7hpqx9vm39a1-hwinfo-21.62/bin/mk_isdnhwdb
shrinking /nix/store/blddg3i1ykj9gslwhc1r7hpqx9vm39a1-hwinfo-21.62/bin/check_hd
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/blddg3i1ykj9gslwhc1r7hpqx9vm39a1-hwinfo-21.62/lib  /nix/store/blddg3i1ykj9gslwhc1r7hpqx9vm39a1-hwinfo-21.62/bin
patching script interpreter paths in /nix/store/blddg3i1ykj9gslwhc1r7hpqx9vm39a1-hwinfo-21.62
/nix/store/blddg3i1ykj9gslwhc1r7hpqx9vm39a1-hwinfo-21.62/bin/convert_hd: interpreter directive changed from " /usr/bin/perl" to "/nix/store/0ingn8cwwnl84i374hcl6nafsm2c5m2p-perl-5.28.0/bin/perl"
/nix/store/blddg3i1ykj9gslwhc1r7hpqx9vm39a1-hwinfo-21.62/bin/getsysinfo: interpreter directive changed from " /bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/blddg3i1ykj9gslwhc1r7hpqx9vm39a1-hwinfo-21.62...
/nix/store/blddg3i1ykj9gslwhc1r7hpqx9vm39a1-hwinfo-21.62
```
