From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Enable some imake builds on darwin
Date: Fri, 20 Apr 2018 06:35:26 +0000
Message-ID: <39173.c382994709@nixpkgs.nixlore.dev>
In-Reply-To: <39173@nixpkgs.nixlore.dev>
References: <39173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39173#issuecomment-382994709
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39173&attempt_id=34b2afd3-27a9-40ba-b8e5-68a32bcd8cdf)

Attempted: xorg.xorgcffiles, xskat, oneko, Xaw3d, gv, xsok

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/jkhj630dc2kfqyafq931m38ma8pq1y07-gv-3.7.4/bin
patching script interpreter paths in /nix/store/jkhj630dc2kfqyafq931m38ma8pq1y07-gv-3.7.4
/nix/store/k41w8cv366mfqpys7xh7f79kh3sw18qa-xorg-cf-files-1.0.6
/nix/store/jkhj630dc2kfqyafq931m38ma8pq1y07-gv-3.7.4/bin/gv-update-userconfig: interpreter directive changed from " /usr/bin/perl" to "/nix/store/cxdmh98g0lvl1dyq304c1lq7f90dh01f-perl-5.24.3/bin/perl"
/nix/store/xpn78hkdslbwlzypyzvahkfxgwpmzh7d-xskat-4.0
checking for references to /build in /nix/store/jkhj630dc2kfqyafq931m38ma8pq1y07-gv-3.7.4...
/nix/store/4sks2689nv5l1n0b3snga8jmfy56d3m3-oneko-1.2.5
/nix/store/cgfc4m6grlqmxnrp5x9l7scy6ivlj0i7-Xaw3d-1.6.2
/nix/store/jkhj630dc2kfqyafq931m38ma8pq1y07-gv-3.7.4
/nix/store/8wrlr3fkxvcvlzrpx0gkljpgqw4qq9qp-xsok-1.02
```
