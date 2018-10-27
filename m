From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hwinfo: 21.58 -> 21.60
Date: Sat, 27 Oct 2018 18:14:20 +0000
Message-ID: <49296.c433643260@nixpkgs.nixlore.dev>
In-Reply-To: <49296@nixpkgs.nixlore.dev>
References: <49296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49296#issuecomment-433643260
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49296&attempt_id=3aa736ba-b628-488a-9ceb-483df0b90130)

Attempted: hwinfo

Partial log (click to expand)
```
shrinking /nix/store/r5fy25925g91szsjjyqzl7laqlq1gzvc-hwinfo-21.60/bin/mk_isdnhwdb
shrinking /nix/store/r5fy25925g91szsjjyqzl7laqlq1gzvc-hwinfo-21.60/bin/hwinfo
shrinking /nix/store/r5fy25925g91szsjjyqzl7laqlq1gzvc-hwinfo-21.60/bin/check_hd
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r5fy25925g91szsjjyqzl7laqlq1gzvc-hwinfo-21.60/lib  /nix/store/r5fy25925g91szsjjyqzl7laqlq1gzvc-hwinfo-21.60/bin
patching script interpreter paths in /nix/store/r5fy25925g91szsjjyqzl7laqlq1gzvc-hwinfo-21.60
/nix/store/r5fy25925g91szsjjyqzl7laqlq1gzvc-hwinfo-21.60/bin/convert_hd: interpreter directive changed from " /usr/bin/perl" to "/nix/store/0ingn8cwwnl84i374hcl6nafsm2c5m2p-perl-5.28.0/bin/perl"
/nix/store/r5fy25925g91szsjjyqzl7laqlq1gzvc-hwinfo-21.60/bin/getsysinfo: interpreter directive changed from " /bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/r5fy25925g91szsjjyqzl7laqlq1gzvc-hwinfo-21.60...
/nix/store/r5fy25925g91szsjjyqzl7laqlq1gzvc-hwinfo-21.60
```
